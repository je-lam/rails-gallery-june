module ApplicationHelper
  def artwork_thumbnail(artwork, **options)
    if artwork.image.attached?
      image_tag artwork.image, **options.reverse_merge(class: "artwork-card-image")
    else
      content_tag :div, "No image", class: "placeholder-image"
    end
  end

  def artwork_card_exhibition_lines(artwork, display: :approved)
    case display
    when :none
      []
    when :submissions
      artwork.exhibition_artworks.filter_map do |submission|
        label = submission.exhibition.title
        label += " (#{submission.status})" unless submission.approved?
        link_to label, exhibition_path(submission.exhibition), class: "artwork-card-exhibition"
      end
    else
      artwork.approved_exhibitions.map do |exhibition|
        link_to exhibition.title, exhibition_path(exhibition), class: "artwork-card-exhibition"
      end
    end
  end

  def artwork_owned_by_current_user?(artwork)
    return false unless current_user&.artist

    artwork.artist_id == current_user.artist.id
  end

  def user_avatar(user, **options)
    if user&.avatar&.attached?
      image_tag user.avatar, **options.reverse_merge(class: "avatar-image")
    else
      image_tag "Default_pfp.jpg", **options.reverse_merge(class: "avatar-image", alt: "Default profile picture")
      # added alt text here for easier searching
    end
  end
end
