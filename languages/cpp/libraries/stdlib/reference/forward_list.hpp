/// Qualify names in `std` after including `<forward_list>`.
namespace std {
  /// std::forward_list is a container that supports fast insertion and removal of elements from anywhere in the container. Fast random access is not supported. It is implemented as a singly-linked list. Compared to std::list this container provides more space efficient storage when bidirectional iteration is not needed.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list)
  class forward_list {
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/assign)
    void assign(size_type count, const T& value);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/assign)
    void assign(InputIt first, InputIt last);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/assign)
    void assign(std::initializer_list<T> ilist);
    /// Returns an iterator to the element before the first element of the container. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/before_begin)
    iterator before_begin();
    /// Returns an iterator to the first element of the forward_list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/begin)
    iterator begin();
    /// Returns an iterator to the element before the first element of the container. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/before_begin)
    const_iterator cbefore_begin();
    /// Returns an iterator to the first element of the forward_list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the forward_list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/end)
    const_iterator cend();
    /// Erases all elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/clear)
    void clear();
    /// Inserts a new element into a position after the specified position in the container. The element is constructed in-place, i.e. no copy or move operations are performed. The constructor of the element is called with exactly the same arguments, as supplied to the function.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/emplace_after)
    iterator emplace_after(const_iterator pos, Args&&... args);
    /// Inserts a new element to the beginning of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/emplace_front)
    void emplace_front(Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the forward_list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/end)
    iterator end();
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/erase_after)
    iterator erase_after(const_iterator pos);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/erase_after)
    iterator erase_after(const_iterator first, const_iterator last);
    /// Returns a reference to the first element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/front)
    reference front();
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/get_allocator)
    allocator_type get_allocator();
    /// Inserts elements after the specified position in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
    iterator insert_after(const_iterator pos, const T& value);
    /// Inserts elements after the specified position in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
    iterator insert_after(const_iterator pos, T&& value);
    /// Inserts elements after the specified position in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
    iterator insert_after(const_iterator pos, size_type count, const T& value);
    /// Inserts elements after the specified position in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
    iterator insert_after(const_iterator pos, InputIt first, InputIt last);
    /// Inserts elements after the specified position in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
    iterator insert_after(const_iterator pos, std::initializer_list<T> ilist);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/max_size)
    size_type max_size();
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
    void merge(forward_list& other);
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
    void merge(forward_list&& other);
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
    void merge(forward_list& other, Compare comp);
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
    void merge(forward_list&& other, Compare comp);
    /// Removes the first element of the container. If there are no elements in the container, the behavior is undefined.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/pop_front)
    void pop_front();
    /// Prepends the given element value to the beginning of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/push_front)
    void push_front(const T& value);
    /// Prepends the given element value to the beginning of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/push_front)
    void push_front(T&& value);
    /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/remove)
    void remove(const T& value);
    /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/remove)
    void remove_if(UnaryPredicate p);
    /// Resizes the container to contain count elements, does nothing if count == std::distance(begin(), end()) (i.e. if count is equal to the current size).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/resize)
    void resize(size_type count);
    /// Resizes the container to contain count elements, does nothing if count == std::distance(begin(), end()) (i.e. if count is equal to the current size).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/resize)
    void resize(size_type count, const value_type& value);
    /// Reverses the order of the elements in the container. No references or iterators become invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/reverse)
    void reverse();
    /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/sort)
    void sort();
    /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/sort)
    void sort(Compare comp);
    /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
    void splice_after(const_iterator pos, forward_list& other);
    /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
    void splice_after(const_iterator pos, forward_list&& other);
    /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
    void splice_after(const_iterator pos, forward_list& other, const_iterator it);
    /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
    void splice_after(const_iterator pos, forward_list&& other, const_iterator it);
    /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
    void splice_after(const_iterator pos, forward_list& other, const_iterator first, const_iterator last);
    /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
    void splice_after(const_iterator pos, forward_list&& other, const_iterator first, const_iterator last);
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/swap)
    void swap(forward_list& other);
    /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/unique)
    void unique();
    /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/unique)
    void unique(BinaryPredicate p);
  };
}
/// Qualify names in `std::pmr` after including `<forward_list>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<forward_list>`.
  namespace pmr {
    /// std::forward_list is a container that supports fast insertion and removal of elements from anywhere in the container. Fast random access is not supported. It is implemented as a singly-linked list. Compared to std::list this container provides more space efficient storage when bidirectional iteration is not needed.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list)
    class forward_list {
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/assign)
      void assign(size_type count, const T& value);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/assign)
      void assign(InputIt first, InputIt last);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/assign)
      void assign(std::initializer_list<T> ilist);
      /// Returns an iterator to the element before the first element of the container. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/before_begin)
      iterator before_begin();
      /// Returns an iterator to the first element of the forward_list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/begin)
      iterator begin();
      /// Returns an iterator to the element before the first element of the container. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/before_begin)
      const_iterator cbefore_begin();
      /// Returns an iterator to the first element of the forward_list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the forward_list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/end)
      const_iterator cend();
      /// Erases all elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/clear)
      void clear();
      /// Inserts a new element into a position after the specified position in the container. The element is constructed in-place, i.e. no copy or move operations are performed. The constructor of the element is called with exactly the same arguments, as supplied to the function.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/emplace_after)
      iterator emplace_after(const_iterator pos, Args&&... args);
      /// Inserts a new element to the beginning of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/emplace_front)
      void emplace_front(Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the forward_list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/end)
      iterator end();
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/erase_after)
      iterator erase_after(const_iterator pos);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/erase_after)
      iterator erase_after(const_iterator first, const_iterator last);
      /// Returns a reference to the first element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/front)
      reference front();
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/get_allocator)
      allocator_type get_allocator();
      /// Inserts elements after the specified position in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
      iterator insert_after(const_iterator pos, const T& value);
      /// Inserts elements after the specified position in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
      iterator insert_after(const_iterator pos, T&& value);
      /// Inserts elements after the specified position in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
      iterator insert_after(const_iterator pos, size_type count, const T& value);
      /// Inserts elements after the specified position in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
      iterator insert_after(const_iterator pos, InputIt first, InputIt last);
      /// Inserts elements after the specified position in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/insert_after)
      iterator insert_after(const_iterator pos, std::initializer_list<T> ilist);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/max_size)
      size_type max_size();
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
      void merge(forward_list& other);
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
      void merge(forward_list&& other);
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
      void merge(forward_list& other, Compare comp);
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/merge)
      void merge(forward_list&& other, Compare comp);
      /// Removes the first element of the container. If there are no elements in the container, the behavior is undefined.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/pop_front)
      void pop_front();
      /// Prepends the given element value to the beginning of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/push_front)
      void push_front(const T& value);
      /// Prepends the given element value to the beginning of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/push_front)
      void push_front(T&& value);
      /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/remove)
      void remove(const T& value);
      /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/remove)
      void remove_if(UnaryPredicate p);
      /// Resizes the container to contain count elements, does nothing if count == std::distance(begin(), end()) (i.e. if count is equal to the current size).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/resize)
      void resize(size_type count);
      /// Resizes the container to contain count elements, does nothing if count == std::distance(begin(), end()) (i.e. if count is equal to the current size).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/resize)
      void resize(size_type count, const value_type& value);
      /// Reverses the order of the elements in the container. No references or iterators become invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/reverse)
      void reverse();
      /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/sort)
      void sort();
      /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/sort)
      void sort(Compare comp);
      /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
      void splice_after(const_iterator pos, forward_list& other);
      /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
      void splice_after(const_iterator pos, forward_list&& other);
      /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
      void splice_after(const_iterator pos, forward_list& other, const_iterator it);
      /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
      void splice_after(const_iterator pos, forward_list&& other, const_iterator it);
      /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
      void splice_after(const_iterator pos, forward_list& other, const_iterator first, const_iterator last);
      /// Moves elements from another forward_list to *this. The elements are inserted after the element pointed to by pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/splice_after)
      void splice_after(const_iterator pos, forward_list&& other, const_iterator first, const_iterator last);
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/swap)
      void swap(forward_list& other);
      /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/unique)
      void unique();
      /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/forward_list/unique)
      void unique(BinaryPredicate p);
    };
  }
}
