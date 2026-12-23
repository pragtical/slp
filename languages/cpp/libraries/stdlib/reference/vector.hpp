/// Qualify names in `std` after including `<vector>`.
namespace std {
  /// std::vector is a sequence container that encapsulates dynamic size arrays.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/vector)
  class vector {
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/assign)
    void assign(size_type count, const T& value);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/assign)
    void assign(InputIt first, InputIt last);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/assign)
    void assign(std::initializer_list<T> ilist);
    /// Returns a reference to the element at specified location pos, with bounds checking.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/at)
    reference at(size_type pos);
    /// Returns a reference to the last element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/back)
    reference back();
    /// Returns an iterator to the first element of the vector.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/begin)
    iterator begin();
    /// Returns the number of elements that the container has currently allocated space for.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/capacity)
    size_type capacity();
    /// Returns an iterator to the first element of the vector.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the vector.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/clear)
    void clear();
    /// Returns a reverse iterator to the first element of the reversed vector. It corresponds to the last element of the non-reversed vector. If the vector is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed vector. It corresponds to the element preceding the first element of the non-reversed vector. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rend)
    const_reverse_iterator crend();
    /// Returns a pointer to the underlying array serving as element storage. The pointer is such that range [data(), data() + size()) is always a valid range, even if the container is empty (data() is not dereferenceable in that case).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/data)
    T* data();
    /// Inserts a new element into the container directly before pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/emplace)
    iterator emplace(const_iterator pos, Args&&... args);
    /// Appends a new element to the end of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/emplace_back)
    void emplace_back(Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the vector.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/end)
    iterator end();
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
    iterator erase(iterator pos);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
    iterator erase(const_iterator pos);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
    iterator erase(iterator first, iterator last);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Returns a reference to the first element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/front)
    reference front();
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/get_allocator)
    allocator_type get_allocator();
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
    iterator insert(const_iterator pos, const T& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
    iterator insert(const_iterator pos, T&& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
    iterator insert(const_iterator pos, size_type count, const T& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
    iterator insert(const_iterator pos, std::initializer_list<T> ilist);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/max_size)
    size_type max_size();
    /// Removes the last element of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/pop_back)
    void pop_back();
    /// Appends the given element value to the end of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/push_back)
    void push_back(const T& value);
    /// Appends the given element value to the end of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/push_back)
    void push_back(T&& value);
    /// Returns a reverse iterator to the first element of the reversed vector. It corresponds to the last element of the non-reversed vector. If the vector is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed vector. It corresponds to the element preceding the first element of the non-reversed vector. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rend)
    reverse_iterator rend();
    /// Increase the capacity of the vector (the total number of elements that the vector can hold without requiring reallocation) to a value that's greater or equal to new_cap. If new_cap is greater than the current capacity(), new storage is allocated, otherwise the function does nothing.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/reserve)
    void reserve(size_type new_cap);
    /// Resizes the container to contain count elements, does nothing if count == size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/resize)
    void resize(size_type count);
    /// Resizes the container to contain count elements, does nothing if count == size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/resize)
    void resize(size_type count, const value_type& value);
    /// Requests the removal of unused capacity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/shrink_to_fit)
    void shrink_to_fit();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/size)
    size_type size();
    /// Exchanges the contents and capacity of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/swap)
    void swap(vector& other);
  };
}
/// Qualify names in `std::pmr` after including `<vector>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<vector>`.
  namespace pmr {
    /// std::vector is a sequence container that encapsulates dynamic size arrays.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/vector)
    class vector {
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/assign)
      void assign(size_type count, const T& value);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/assign)
      void assign(InputIt first, InputIt last);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/assign)
      void assign(std::initializer_list<T> ilist);
      /// Returns a reference to the element at specified location pos, with bounds checking.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/at)
      reference at(size_type pos);
      /// Returns a reference to the last element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/back)
      reference back();
      /// Returns an iterator to the first element of the vector.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/begin)
      iterator begin();
      /// Returns the number of elements that the container has currently allocated space for.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/capacity)
      size_type capacity();
      /// Returns an iterator to the first element of the vector.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the vector.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/clear)
      void clear();
      /// Returns a reverse iterator to the first element of the reversed vector. It corresponds to the last element of the non-reversed vector. If the vector is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed vector. It corresponds to the element preceding the first element of the non-reversed vector. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rend)
      const_reverse_iterator crend();
      /// Returns a pointer to the underlying array serving as element storage. The pointer is such that range [data(), data() + size()) is always a valid range, even if the container is empty (data() is not dereferenceable in that case).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/data)
      T* data();
      /// Inserts a new element into the container directly before pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/emplace)
      iterator emplace(const_iterator pos, Args&&... args);
      /// Appends a new element to the end of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/emplace_back)
      void emplace_back(Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the vector.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/end)
      iterator end();
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
      iterator erase(iterator pos);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
      iterator erase(const_iterator pos);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
      iterator erase(iterator first, iterator last);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Returns a reference to the first element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/front)
      reference front();
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/get_allocator)
      allocator_type get_allocator();
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
      iterator insert(const_iterator pos, const T& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
      iterator insert(const_iterator pos, T&& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
      iterator insert(const_iterator pos, size_type count, const T& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/insert)
      iterator insert(const_iterator pos, std::initializer_list<T> ilist);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/max_size)
      size_type max_size();
      /// Removes the last element of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/pop_back)
      void pop_back();
      /// Appends the given element value to the end of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/push_back)
      void push_back(const T& value);
      /// Appends the given element value to the end of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/push_back)
      void push_back(T&& value);
      /// Returns a reverse iterator to the first element of the reversed vector. It corresponds to the last element of the non-reversed vector. If the vector is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed vector. It corresponds to the element preceding the first element of the non-reversed vector. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/rend)
      reverse_iterator rend();
      /// Increase the capacity of the vector (the total number of elements that the vector can hold without requiring reallocation) to a value that's greater or equal to new_cap. If new_cap is greater than the current capacity(), new storage is allocated, otherwise the function does nothing.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/reserve)
      void reserve(size_type new_cap);
      /// Resizes the container to contain count elements, does nothing if count == size().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/resize)
      void resize(size_type count);
      /// Resizes the container to contain count elements, does nothing if count == size().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/resize)
      void resize(size_type count, const value_type& value);
      /// Requests the removal of unused capacity.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/shrink_to_fit)
      void shrink_to_fit();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/size)
      size_type size();
      /// Exchanges the contents and capacity of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/vector/swap)
      void swap(vector& other);
    };
  }
}
