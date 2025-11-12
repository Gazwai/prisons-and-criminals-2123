require "application_system_test_case"

class PrisonsTest < ApplicationSystemTestCase
  setup do
    @prison = prisons(:one)
  end

  test "visiting the index" do
    visit prisons_url
    assert_selector "h1", text: "Prisons"
  end

  test "should create prison" do
    visit prisons_url
    click_on "New prison"

    fill_in "Banner url", with: @prison.banner_url
    fill_in "Name", with: @prison.name
    click_on "Create Prison"

    assert_text "Prison was successfully created"
    click_on "Back"
  end

  test "should update Prison" do
    visit prison_url(@prison)
    click_on "Edit this prison", match: :first

    fill_in "Banner url", with: @prison.banner_url
    fill_in "Name", with: @prison.name
    click_on "Update Prison"

    assert_text "Prison was successfully updated"
    click_on "Back"
  end

  test "should destroy Prison" do
    visit prison_url(@prison)
    click_on "Destroy this prison", match: :first

    assert_text "Prison was successfully destroyed"
  end
end
