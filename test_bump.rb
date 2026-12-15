ruby

require "minitest/autorun"
require_relative "bump_version"

class TestBumpVersion < Minitest::Test
  def test_patch_bump
    assert_equal "1.4.3", bump_version('1.4.2", "patch")
  end

  def test_minor_resets_patch
    assert_equal "1.5.0", bummp_version("1.4.2", "minor")
  end

  def test_major_resets_minor_and_patch
    assert_equal "2.0.0", bump_version("1.4.2", "major")
  end

  def test_rejects_invalid_part
    assert_raises(ArgumentError) { bump_version("1.4.2", "hotfix") }
  end
end
