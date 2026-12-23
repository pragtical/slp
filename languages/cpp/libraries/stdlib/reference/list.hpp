/// Qualify names in `std` after including `<list>`.
namespace std {
  /// std::list is a container that supports constant time insertion and removal of elements from anywhere in the container. Fast random access is not supported. It is usually implemented as a doubly-linked list. Compared to std::forward_list this container provides bidirectional iteration capability while being less space efficient.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/list)
  class list {
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/assign)
    void assign(size_type count, const T& value);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/assign)
    void assign(InputIt first, InputIt last);
    /// Replaces the contents of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/assign)
    void assign(std::initializer_list<T> ilist);
    /// Returns a reference to the last element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/back)
    reference back();
    /// Returns an iterator to the first element of the list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/begin)
    iterator begin();
    /// Returns an iterator to the first element of the list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/clear)
    void clear();
    /// Returns a reverse iterator to the first element of the reversed list. It corresponds to the last element of the non-reversed list. If the list is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed list. It corresponds to the element preceding the first element of the non-reversed list. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rend)
    const_reverse_iterator crend();
    /// Inserts a new element into the container directly before pos.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/emplace)
    iterator emplace(const_iterator pos, Args&&... args);
    /// Appends a new element to the end of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/emplace_back)
    void emplace_back(Args&&... args);
    /// Inserts a new element to the beginning of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/emplace_front)
    void emplace_front(Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the list.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/end)
    iterator end();
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
    iterator erase(iterator pos);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
    iterator erase(const_iterator pos);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
    iterator erase(iterator first, iterator last);
    /// Erases the specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Returns a reference to the first element in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/front)
    reference front();
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/get_allocator)
    allocator_type get_allocator();
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
    iterator insert(const_iterator pos, const T& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
    iterator insert(const_iterator pos, T&& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
    iterator insert(const_iterator pos, size_type count, const T& value);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
    iterator insert(const_iterator pos, InputIt first, InputIt last);
    /// Inserts elements at the specified location in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
    iterator insert(const_iterator pos, std::initializer_list<T> ilist);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/max_size)
    size_type max_size();
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
    void merge(list& other);
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
    void merge(list&& other);
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
    void merge(list& other, Compare comp);
    /// The function does nothing if other refers to the same object as *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
    void merge(list&& other, Compare comp);
    /// Removes the last element of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/pop_back)
    void pop_back();
    /// Removes the first element of the container. If there are no elements in the container, the behavior is undefined.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/pop_front)
    void pop_front();
    /// Appends the given element value to the end of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_back)
    void push_back(const T& value);
    /// Appends the given element value to the end of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_back)
    void push_back(T&& value);
    /// Prepends the given element value to the beginning of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_front)
    void push_front(const T& value);
    /// Prepends the given element value to the beginning of the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_front)
    void push_front(T&& value);
    /// Returns a reverse iterator to the first element of the reversed list. It corresponds to the last element of the non-reversed list. If the list is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rbegin)
    reverse_iterator rbegin();
    /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/remove)
    void remove(const T& value);
    /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/remove)
    void remove_if(UnaryPredicate p);
    /// Returns a reverse iterator to the element following the last element of the reversed list. It corresponds to the element preceding the first element of the non-reversed list. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rend)
    reverse_iterator rend();
    /// Resizes the container to contain count elements, does nothing if count == size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/resize)
    void resize(size_type count);
    /// Resizes the container to contain count elements, does nothing if count == size().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/resize)
    void resize(size_type count, const value_type& value);
    /// Reverses the order of the elements in the container. No references or iterators become invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/reverse)
    void reverse();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/size)
    size_type size();
    /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/sort)
    void sort();
    /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/sort)
    void sort(Compare comp);
    /// Transfers elements from one list to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
    void splice(const_iterator pos, list& other);
    /// Transfers elements from one list to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
    void splice(const_iterator pos, list&& other);
    /// Transfers elements from one list to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
    void splice(const_iterator pos, list& other, const_iterator it);
    /// Transfers elements from one list to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
    void splice(const_iterator pos, list&& other, const_iterator it);
    /// Transfers elements from one list to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
    void splice(const_iterator pos, list& other, const_iterator first, const_iterator last);
    /// Transfers elements from one list to another.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
    void splice(const_iterator pos, list&& other, const_iterator first, const_iterator last);
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/swap)
    void swap(list& other);
    /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/unique)
    void unique();
    /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list/unique)
    void unique(BinaryPredicate p);
  };
}
/// Qualify names in `std::pmr` after including `<list>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<list>`.
  namespace pmr {
    /// std::list is a container that supports constant time insertion and removal of elements from anywhere in the container. Fast random access is not supported. It is usually implemented as a doubly-linked list. Compared to std::forward_list this container provides bidirectional iteration capability while being less space efficient.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/list)
    class list {
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/assign)
      void assign(size_type count, const T& value);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/assign)
      void assign(InputIt first, InputIt last);
      /// Replaces the contents of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/assign)
      void assign(std::initializer_list<T> ilist);
      /// Returns a reference to the last element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/back)
      reference back();
      /// Returns an iterator to the first element of the list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/begin)
      iterator begin();
      /// Returns an iterator to the first element of the list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/clear)
      void clear();
      /// Returns a reverse iterator to the first element of the reversed list. It corresponds to the last element of the non-reversed list. If the list is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed list. It corresponds to the element preceding the first element of the non-reversed list. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rend)
      const_reverse_iterator crend();
      /// Inserts a new element into the container directly before pos.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/emplace)
      iterator emplace(const_iterator pos, Args&&... args);
      /// Appends a new element to the end of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/emplace_back)
      void emplace_back(Args&&... args);
      /// Inserts a new element to the beginning of the container. The element is constructed through std::allocator_traits::construct, which typically uses placement-new to construct the element in-place at the location provided by the container. The arguments args... are forwarded to the constructor as std::forward<Args>(args)....
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/emplace_front)
      void emplace_front(Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the list.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/end)
      iterator end();
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
      iterator erase(iterator pos);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
      iterator erase(const_iterator pos);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
      iterator erase(iterator first, iterator last);
      /// Erases the specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Returns a reference to the first element in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/front)
      reference front();
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/get_allocator)
      allocator_type get_allocator();
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
      iterator insert(const_iterator pos, const T& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
      iterator insert(const_iterator pos, T&& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
      iterator insert(const_iterator pos, size_type count, const T& value);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
      iterator insert(const_iterator pos, InputIt first, InputIt last);
      /// Inserts elements at the specified location in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/insert)
      iterator insert(const_iterator pos, std::initializer_list<T> ilist);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/max_size)
      size_type max_size();
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
      void merge(list& other);
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
      void merge(list&& other);
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
      void merge(list& other, Compare comp);
      /// The function does nothing if other refers to the same object as *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/merge)
      void merge(list&& other, Compare comp);
      /// Removes the last element of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/pop_back)
      void pop_back();
      /// Removes the first element of the container. If there are no elements in the container, the behavior is undefined.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/pop_front)
      void pop_front();
      /// Appends the given element value to the end of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_back)
      void push_back(const T& value);
      /// Appends the given element value to the end of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_back)
      void push_back(T&& value);
      /// Prepends the given element value to the beginning of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_front)
      void push_front(const T& value);
      /// Prepends the given element value to the beginning of the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/push_front)
      void push_front(T&& value);
      /// Returns a reverse iterator to the first element of the reversed list. It corresponds to the last element of the non-reversed list. If the list is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rbegin)
      reverse_iterator rbegin();
      /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/remove)
      void remove(const T& value);
      /// Removes all elements satisfying specific criteria. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/remove)
      void remove_if(UnaryPredicate p);
      /// Returns a reverse iterator to the element following the last element of the reversed list. It corresponds to the element preceding the first element of the non-reversed list. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/rend)
      reverse_iterator rend();
      /// Resizes the container to contain count elements, does nothing if count == size().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/resize)
      void resize(size_type count);
      /// Resizes the container to contain count elements, does nothing if count == size().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/resize)
      void resize(size_type count, const value_type& value);
      /// Reverses the order of the elements in the container. No references or iterators become invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/reverse)
      void reverse();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/size)
      size_type size();
      /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/sort)
      void sort();
      /// Sorts the elements and preserves the order of equivalent elements. No references or iterators become invalidated.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/sort)
      void sort(Compare comp);
      /// Transfers elements from one list to another.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
      void splice(const_iterator pos, list& other);
      /// Transfers elements from one list to another.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
      void splice(const_iterator pos, list&& other);
      /// Transfers elements from one list to another.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
      void splice(const_iterator pos, list& other, const_iterator it);
      /// Transfers elements from one list to another.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
      void splice(const_iterator pos, list&& other, const_iterator it);
      /// Transfers elements from one list to another.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
      void splice(const_iterator pos, list& other, const_iterator first, const_iterator last);
      /// Transfers elements from one list to another.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/splice)
      void splice(const_iterator pos, list&& other, const_iterator first, const_iterator last);
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/swap)
      void swap(list& other);
      /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/unique)
      void unique();
      /// Removes all consecutive duplicate elements from the container. Only the first element in each group of equal elements is left. Invalidates only the iterators and references to the removed elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/list/unique)
      void unique(BinaryPredicate p);
    };
  }
}
