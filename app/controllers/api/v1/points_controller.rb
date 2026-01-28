module Api
  module V1
    class PointsController < BaseController
      before_action :set_point, only: %i[show update destroy]

      def index
        render json: Point.includes(:user).all.map { |p| point_json(p) }
      end

      def show
        render json: point_json(@point)
      end

      def create
        point = Point.new(point_params)
        if point.save
          render json: point_json(point), status: :created
        else
          render json: { errors: point.errors }, status: :unprocessable_entity
        end
      end

      def update
        if @point.update(point_params)
          render json: point_json(@point)
        else
          render json: { errors: @point.errors }, status: :unprocessable_entity
        end
      end

      def destroy
        @point.destroy
        head :no_content
      end

      # GET /api/v1/points/nearby?longitude=X&latitude=Y&distance=Z
      def nearby
        origin = build_point(params[:longitude], params[:latitude])
        distance = (params[:distance] || 1000).to_f

        points = Point
          .where("ST_DWithin(lonlat, ?::geography, ?)", origin.as_text, distance)
          .order(Arel.sql("ST_Distance(lonlat, '#{origin.as_text}'::geography)"))

        render json: points.map { |p| point_json(p) }
      end

      private

      def set_point
        @point = Point.find(params[:id])
      end

      def point_params
        permitted = params.expect(point: [:name, :description, :user_id, :longitude, :latitude])
        if permitted[:longitude] && permitted[:latitude]
          permitted[:lonlat] = build_point(permitted.delete(:longitude), permitted.delete(:latitude))
        end
        permitted
      end

      def build_point(longitude, latitude)
        factory = RGeo::Geographic.spherical_factory(srid: 4326)
        factory.point(longitude.to_f, latitude.to_f)
      end

      def point_json(point)
        {
          id: point.id,
          name: point.name,
          description: point.description,
          longitude: point.longitude,
          latitude: point.latitude,
          user_id: point.user_id,
          created_at: point.created_at,
          updated_at: point.updated_at
        }
      end
    end
  end
end
