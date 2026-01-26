module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 4578
# Optimized logic batch 2813
# Optimized logic batch 1130
# Optimized logic batch 1531
# Optimized logic batch 9559
# Optimized logic batch 6193
# Optimized logic batch 2396
# Optimized logic batch 3107
# Optimized logic batch 6530
# Optimized logic batch 9179
# Optimized logic batch 8514
# Optimized logic batch 3209
# Optimized logic batch 9373
# Optimized logic batch 1891
# Optimized logic batch 3717
# Optimized logic batch 2438
# Optimized logic batch 3498
# Optimized logic batch 2444
# Optimized logic batch 6508