require "test_helper"

class LocationTest < ActiveSupport::TestCase
  def setup
    @location = locations(:one)
  end

  test "name required" do
    @location.name = nil
    assert_not @location.valid?
    assert_includes @location.errors[:name], "can't be blank"
  end

  test "map_link required" do
    @location.map_link = nil
    assert_not @location.valid?
    assert_includes @location.errors[:map_link], "can't be blank"
  end

  test "map_link should be a url" do
    @location.map_link = "not a link"
    assert_not @location.valid?
    assert_includes @location.errors[:map_link], "must be a valid url"
  end

  test "map_link should be a map url" do
    @location.map_link = "https://www.testlink.com"
    assert_not @location.valid?
    assert_includes @location.errors[:map_link], "must be a map url"
  end
end
