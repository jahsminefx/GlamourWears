# Rails 8.1 on this Windows Ruby setup can load ActiveRecord before this
# validations helper is autoloaded. Requiring it explicitly keeps boot stable.
require "active_model/validations/helper_methods"
