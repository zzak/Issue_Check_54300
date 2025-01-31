class Image < ApplicationRecord
  has_one_attached :original do |attachable|
    saver = { quality: 80, smart_subsample: true, lossless: false, strip: true }

    attachable.variant :tiny, resize_to_fill: [120, 120, { crop: :low }],
      preprocessed: true,
      format: :webp,
      saver: saver

    attachable.variant :thumb, resize_to_fill: [200, 200, { crop: :low }],
      preprocessed: true,
      format: "webp",
      saver: saver
  end
end
