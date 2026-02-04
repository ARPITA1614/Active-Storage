class Post < ApplicationRecord
  has_one_attached :image
  has_many_attached :videos
  has_many_attached :documents

  validate :acceptable_files

  def acceptable_files
    return unless image.attached?

    unless image.byte_size <= 5.megabytes
      errors.add(:image, "is too big")
    end

    unless image.content_type.starts_with?('image/')
      errors.add(:image, "must be an image")
    end

    videos.each do |video|
      unless video.content_type.start_with?('video/')
        errors.add(:videos, "must be a video")
      end
    end

    documents.each do |doc|
      unless [ "application/pdf", "application/msword", 
              "application/vnd.openxmlformats-officedocument.wordprocessingml.document"].include?(doc.content_type)
        errors.add(:documents, "must be a PDF or Word document")
      end
    end
  end
end
