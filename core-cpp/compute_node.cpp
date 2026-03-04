#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 4093
// Optimized logic batch 9744
// Optimized logic batch 5968
// Optimized logic batch 7991
// Optimized logic batch 7360
// Optimized logic batch 3100
// Optimized logic batch 1978
// Optimized logic batch 9644
// Optimized logic batch 9719
// Optimized logic batch 2537
// Optimized logic batch 4247
// Optimized logic batch 9368
// Optimized logic batch 5854
// Optimized logic batch 3868
// Optimized logic batch 2504
// Optimized logic batch 2099
// Optimized logic batch 9098
// Optimized logic batch 9228
// Optimized logic batch 4112
// Optimized logic batch 6500
// Optimized logic batch 4596
// Optimized logic batch 7768