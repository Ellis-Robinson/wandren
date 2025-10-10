class Location < ApplicationRecord
  validates :name, :map_link, presence: true
  validates :map_link, format: { with: URI::DEFAULT_PARSER.make_regexp, message: "must be a valid url" }
  validates :map_link, format: { with: /https?:\/\/(www\.)?google\.[^\/]+\/maps/, message: "must be a map url" }
end
