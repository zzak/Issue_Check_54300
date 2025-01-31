json.extract! image, :id, :original, :created_at, :updated_at
json.url image_url(image, format: :json)
json.original url_for(image.original)
