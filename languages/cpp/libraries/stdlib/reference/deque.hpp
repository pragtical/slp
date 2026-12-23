/// Qualify names in `std` after including `<deque>`.
namespace std {
  /// std::deque (double-ended queue) is an indexed sequence container that allows fast insertion and deletion at both its beginning and its end. In addition, insertion and deletion at either end of a deque never invalidates pointers or references to the rest of the elements.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/deque)
  class deque {
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/assign)
    void assign(size_type count, const T& value);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/assign)
    void assign(InputIt first, InputIt last);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/assign)
    void assign(std::initializer_list<T> ilist);
    /// Returns a reference to the element at specified location pos, with bounds checking.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/at)
    reference at(size_type pos);
    /// Returns a reference to the last element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/back)
    reference back();
    /// Returns an iterator to the first element of the deque.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/begin)
    iterator begin();
    /// Returns an iterator to the first element of the deque.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the deque.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/clear)
    void clear();
    /// Returns a reverse iterator to the first element of the reversed deque. It corresponds to the last element of the non-reversed deque. If the deque is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed deque. It corresponds to the element preceding the first element of the non-reversed deque. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rend)
    const_reverse_iterator crend();
    /// Inserts a new element into the container directly before pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/emplace)
    iterator emplace(const_iterator pos, Args&&... args);
    /// Appends a new element to the end of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/emplace_back)
    void emplace_back(Args&&... args);
    /// Inserts a new element to the beginning of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/emplace_front)
    void emplace_front(Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the deque.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/end)
    iterator end();
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
    iterator erase(iterator pos);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
    iterator erase(const_iterator pos);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
    iterator erase(iterator first, iterator last);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Returns a reference to the first element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/front)
    reference front();
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/get_allocator)
    allocator_type get_allocator();
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
    iterator insert(const_iterator pos, const T& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
    iterator insert(const_iterator pos, T&& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
    iterator insert(const_iterator pos, size_type count, const T& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
    iterator insert(const_iterator pos, std::initializer_list<T> ilist);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/max_size)
    size_type max_size();
    /// Removes the last element of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/pop_back)
    void pop_back();
    /// Removes the first element of the container. If there are no elements in the container, the behavior is undefined.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/pop_front)
    void pop_front();
    /// Appends the given element value to the end of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_back)
    void push_back(const T& value);
    /// Appends the given element value to the end of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_back)
    void push_back(T&& value);
    /// Prepends the given element value to the beginning of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_front)
    void push_front(const T& value);
    /// Prepends the given element value to the beginning of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_front)
    void push_front(T&& value);
    /// Returns a reverse iterator to the first element of the reversed deque. It corresponds to the last element of the non-reversed deque. If the deque is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed deque. It corresponds to the element preceding the first element of the non-reversed deque. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rend)
    reverse_iterator rend();
    /// Resizes the container to contain count elements, does nothing if count == size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/resize)
    void resize(size_type count);
    /// Resizes the container to contain count elements, does nothing if count == size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/resize)
    void resize(size_type count, const value_type& value);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/swap)
    void swap(deque& other);
  };
}
/// Qualify names in `std::pmr` after including `<deque>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<deque>`.
  namespace pmr {
    /// std::deque (double-ended queue) is an indexed sequence container that allows fast insertion and deletion at both its beginning and its end. In addition, insertion and deletion at either end of a deque never invalidates pointers or references to the rest of the elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/deque)
    class deque {
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/assign)
      void assign(size_type count, const T& value);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/assign)
      void assign(InputIt first, InputIt last);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/assign)
      void assign(std::initializer_list<T> ilist);
      /// Returns a reference to the element at specified location pos, with bounds checking.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/at)
      reference at(size_type pos);
      /// Returns a reference to the last element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/back)
      reference back();
      /// Returns an iterator to the first element of the deque.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/begin)
      iterator begin();
      /// Returns an iterator to the first element of the deque.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the deque.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/clear)
      void clear();
      /// Returns a reverse iterator to the first element of the reversed deque. It corresponds to the last element of the non-reversed deque. If the deque is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed deque. It corresponds to the element preceding the first element of the non-reversed deque. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rend)
      const_reverse_iterator crend();
      /// Inserts a new element into the container directly before pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/emplace)
      iterator emplace(const_iterator pos, Args&&... args);
      /// Appends a new element to the end of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/emplace_back)
      void emplace_back(Args&&... args);
      /// Inserts a new element to the beginning of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/emplace_front)
      void emplace_front(Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the deque.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/end)
      iterator end();
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
      iterator erase(iterator pos);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
      iterator erase(const_iterator pos);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
      iterator erase(iterator first, iterator last);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Returns a reference to the first element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/front)
      reference front();
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/get_allocator)
      allocator_type get_allocator();
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
      iterator insert(const_iterator pos, const T& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
      iterator insert(const_iterator pos, T&& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
      iterator insert(const_iterator pos, size_type count, const T& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/insert)
      iterator insert(const_iterator pos, std::initializer_list<T> ilist);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/max_size)
      size_type max_size();
      /// Removes the last element of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/pop_back)
      void pop_back();
      /// Removes the first element of the container. If there are no elements in the container, the behavior is undefined.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/pop_front)
      void pop_front();
      /// Appends the given element value to the end of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_back)
      void push_back(const T& value);
      /// Appends the given element value to the end of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_back)
      void push_back(T&& value);
      /// Prepends the given element value to the beginning of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_front)
      void push_front(const T& value);
      /// Prepends the given element value to the beginning of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/push_front)
      void push_front(T&& value);
      /// Returns a reverse iterator to the first element of the reversed deque. It corresponds to the last element of the non-reversed deque. If the deque is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed deque. It corresponds to the element preceding the first element of the non-reversed deque. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/rend)
      reverse_iterator rend();
      /// Resizes the container to contain count elements, does nothing if count == size().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/resize)
      void resize(size_type count);
      /// Resizes the container to contain count elements, does nothing if count == size().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/resize)
      void resize(size_type count, const value_type& value);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/deque/swap)
      void swap(deque& other);
    };
  }
}
