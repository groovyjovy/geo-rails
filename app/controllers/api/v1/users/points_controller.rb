module Api
  module V1
    module Users
      class PointsController < BaseController
        before_action :set_user

        def index
          render json: @user.points.map { |p| point_json(p) }
        end

        def create
          point = @user.points.build(point_params)
          if point.save
            render json: point_json(point), status: :created
          else
            render json: { errors: point.errors }, status: :unprocessable_entity
          end
        end

        private

        def set_user
          @user = User.find(params[:user_id])
        end

        def point_params
          permitted = params.expect(point: [:name, :description, :longitude, :latitude])
          if permitted[:longitude] && permitted[:latitude]
            factory = RGeo::Geographic.spherical_factory(srid: 4326)
            permitted[:lonlat] = factory.point(permitted.delete(:longitude).to_f, permitted.delete(:latitude).to_f)
          end
          permitted
        end

        def point_json(point)
          {
            id: point.id,
            name: point.name,
            description: point.description,
            longitude: point.lonlat.x,
            latitude: point.lonlat.y,
            user_id: point.user_id,
            created_at: point.created_at,
            updated_at: point.updated_at
          }
        end
      end
    end
  end
end
