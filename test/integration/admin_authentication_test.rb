require "test_helper"

class AdminAuthenticationTest < ActionDispatch::IntegrationTest
  test "admin users land on admin dashboard after sign in" do
    User.create!(
      name: "Test Admin",
      email: "admin-login@example.com",
      phone: "08022222222",
      role: :super_admin,
      password: "password123",
      password_confirmation: "password123"
    )

    post user_session_path,
      params: {
        user: {
          email: "admin-login@example.com",
          password: "password123"
        }
      },
      headers: modern_browser_headers

    assert_redirected_to admin_root_path
  end

  test "customer users land on storefront after sign in" do
    User.create!(
      name: "Test Customer",
      email: "customer-login@example.com",
      phone: "08011111111",
      role: :customer,
      password: "password123",
      password_confirmation: "password123"
    )

    post user_session_path,
      params: {
        user: {
          email: "customer-login@example.com",
          password: "password123"
        }
      },
      headers: modern_browser_headers

    assert_redirected_to root_path
  end

  private

  def modern_browser_headers
    {
      "HTTP_USER_AGENT" => "Mozilla/5.0 AppleWebKit/537.36 Chrome/126.0 Safari/537.36"
    }
  end
end
