require "test_helper"

class ReleaseExpiredReservationsJobTest < ActiveJob::TestCase
  test "releases expired reservations" do
    product = create_product
    product.update!(status: :reserved, reserved_until: 1.minute.ago)

    ReleaseExpiredReservationsJob.perform_now

    assert product.reload.available?
    assert_nil product.reserved_until
  end
end
