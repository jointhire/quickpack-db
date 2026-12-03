require "quickpack/db/general"

module Quickpack
  module Db
    class Base

      extend General

      config = connection_settings
      if config[:twoway_conv_load] && config[:twoway_conv_class]
        require config[:twoway_conv_load]
        extend Object.const_get(config[:twoway_conv_class])
      end


    end

  end
end
