/// Qualify names in `std` after including `<stack>`.
namespace std {
  /// The std::stack class is a container adaptor that gives the programmer the functionality of a stack - specifically, a LIFO (last-in, first-out) data structure.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/stack)
  class stack {
    /// The std::stack class is a container adaptor that gives the programmer the functionality of a stack - specifically, a LIFO (last-in, first-out) data structure.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack)
    extern auto c;
    /// Pushes a new element on top of the stack. The element is constructed in-place, i.e. no copy or move operations are performed. The constructor of the element is called with exactly the same arguments as supplied to the function.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/emplace)
    void emplace(Args&&... args);
    /// Checks if the underlying container has no elements. Equivalent to: return c.empty().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/empty)
    bool empty();
    /// Removes the top element from the stack. Effectively calls c.pop_back().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/pop)
    void pop();
    /// Pushes the given element value to the top of the stack.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/push)
    void push(const value_type& value);
    /// Pushes the given element value to the top of the stack.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/push)
    void push(value_type&& value);
    /// Returns the number of elements in the container adaptor. Equivalent to: return c.size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/size)
    size_type size();
    /// Include `<stack>` to use `std::stack::swap`.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/swap)
    void swap(stack& other);
    /// Returns reference to the top element in the stack. This is the most recently pushed element. This element will be removed on a call to pop(). Equivalent to: c.back().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/stack/top)
    reference top();
  };
}
