/// Qualify names in `std` after including `<queue>`.
namespace std {
  /// The priority queue is a container adaptor that provides constant time lookup of the largest (by default) element, at the expense of logarithmic insertion and extraction.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue)
  class priority_queue {
    /// The priority queue is a container adaptor that provides constant time lookup of the largest (by default) element, at the expense of logarithmic insertion and extraction.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue)
    extern auto c;
    /// Pushes a new element to the priority queue. The element is constructed in-place, i.e. no copy or move operations are performed. The constructor of the element is called with exactly the same arguments as supplied to the function.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/emplace)
    void emplace(Args&&... args);
    /// Checks if the underlying container has no elements. Equivalent to: return c.empty().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/empty)
    bool empty();
    /// Removes the top element from the priority queue. Effectively calls std::pop_heap(c.begin(), c.end(), comp); c.pop_back();.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/pop)
    void pop();
    /// Pushes the given element value to the priority queue.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/push)
    void push(const value_type& value);
    /// Pushes the given element value to the priority queue.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/push)
    void push(value_type&& value);
    /// Returns the number of elements in the container adaptor. Equivalent to: return c.size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/size)
    size_type size();
    /// Include `<queue>` to use `std::priority_queue::swap`.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/swap)
    void swap(priority_queue& other);
    /// Returns reference to the top element in the priority queue. This element will be removed on a call to pop(). If default comparison function is used, the returned element is also the greatest among the elements in the queue.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/priority_queue/top)
    const_reference top();
  };
  /// The std::queue class template is a container adaptor that gives the functionality of a queue - specifically, a FIFO (first-in, first-out) data structure.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/queue)
  class queue {
    /// Returns reference to the last element in the queue. This is the most recently pushed element. Effectively calls c.back().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/back)
    reference back();
    /// The std::queue class template is a container adaptor that gives the functionality of a queue - specifically, a FIFO (first-in, first-out) data structure.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue)
    extern auto c;
    /// Pushes a new element to the end of the queue. The element is constructed in-place, i.e. no copy or move operations are performed. The constructor of the element is called with exactly the same arguments as supplied to the function.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/emplace)
    void emplace(Args&&... args);
    /// Checks if the underlying container has no elements. Equivalent to: return c.empty().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/empty)
    bool empty();
    /// Returns reference to the first element in the queue. This element will be the first element to be removed on a call to pop(). Effectively calls c.front().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/front)
    reference front();
    /// Removes an element from the front of the queue. Effectively calls c.pop_front().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/pop)
    void pop();
    /// Pushes the given element value to the end of the queue.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/push)
    void push(const value_type& value);
    /// Pushes the given element value to the end of the queue.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/push)
    void push(value_type&& value);
    /// Returns the number of elements in the container adaptor. Equivalent to: return c.size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/size)
    size_type size();
    /// Include `<queue>` to use `std::queue::swap`.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/queue/swap)
    void swap(queue& other);
  };
}
