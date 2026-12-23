/// Qualify names in `std` after including `<map>`.
namespace std {
  /// std::map is a sorted associative container that contains key-value pairs with unique keys. Keys are sorted by using the comparison function Compare. Search, removal, and insertion operations have logarithmic complexity. Maps are usually implemented as Red–black trees.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/map)
  class map {
    /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/at)
    T& at(const Key& key);
    /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/at)
    T& at(const K& x);
    /// Returns an iterator to the first element of the map.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/begin)
    iterator begin();
    /// Returns an iterator to the first element of the map.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the map.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/count)
    size_type count(const K& x);
    /// Returns a reverse iterator to the first element of the reversed map. It corresponds to the last element of the non-reversed map. If the map is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed map. It corresponds to the element preceding the first element of the non-reversed map. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rend)
    const_reverse_iterator crend();
    /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/emplace)
    std::pair<iterator, bool> emplace(Args&&... args);
    /// Inserts a new element into the container as close as possible to the position just before hint.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the map.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/end)
    iterator end();
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/get_allocator)
    allocator_type get_allocator();
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    std::pair<iterator, bool> insert(const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    std::pair<iterator, bool> insert(P&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    std::pair<iterator, bool> insert(value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    iterator insert(iterator pos, const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    iterator insert(const_iterator pos, const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    iterator insert(const_iterator pos, P&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    iterator insert(const_iterator pos, value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    insert_return_type insert(node_type&& nh);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
    iterator insert(const_iterator pos, node_type&& nh);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
    std::pair<iterator, bool> insert_or_assign(const Key& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
    std::pair<iterator, bool> insert_or_assign(Key&& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
    std::pair<iterator, bool> insert_or_assign(K&& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
    iterator insert_or_assign(const_iterator hint, const Key& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
    iterator insert_or_assign(const_iterator hint, Key&& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
    iterator insert_or_assign(const_iterator hint, K&& k, M&& obj);
    /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/key_comp)
    key_compare key_comp();
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/lower_bound)
    iterator lower_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/lower_bound)
    iterator lower_bound(const K& x);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
    void merge(std::map<Key, T, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
    void merge(std::map<Key, T, C2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
    void merge(std::multimap<Key, T, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
    void merge(std::multimap<Key, T, C2, Allocator>&& source);
    /// Returns a reverse iterator to the first element of the reversed map. It corresponds to the last element of the non-reversed map. If the map is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed map. It corresponds to the element preceding the first element of the non-reversed map. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rend)
    reverse_iterator rend();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/swap)
    void swap(map& other);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
    std::pair<iterator, bool> try_emplace(const Key& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
    std::pair<iterator, bool> try_emplace(Key&& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
    std::pair<iterator, bool> try_emplace(K&& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
    iterator try_emplace(const_iterator hint, const Key& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
    iterator try_emplace(const_iterator hint, Key&& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
    iterator try_emplace(const_iterator hint, K&& k, Args&&... args);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/upper_bound)
    iterator upper_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/upper_bound)
    iterator upper_bound(const K& x);
    /// Returns a function object that compares objects of type std::map::value_type (key-value pairs) by using key_comp to compare the first components of the pairs.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map/value_comp)
    std::map::value_compare value_comp();
  };
  /// std::multimap is an associative container that contains a sorted list of key-value pairs, while permitting multiple entries with the same key. Sorting is done according to the comparison function Compare, applied to the keys. Search, insertion, and removal operations have logarithmic complexity.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap)
  class multimap {
    /// Returns an iterator to the first element of the multimap.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/begin)
    iterator begin();
    /// Returns an iterator to the first element of the multimap.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/begin)
    const_iterator cbegin();
    /// Returns an iterator to the element following the last element of the multimap.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/end)
    const_iterator cend();
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equivalent to the specified argument.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/count)
    size_type count(const K& x);
    /// Returns a reverse iterator to the first element of the reversed multimap. It corresponds to the last element of the non-reversed multimap. If the multimap is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rbegin)
    const_reverse_iterator crbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed multimap. It corresponds to the element preceding the first element of the non-reversed multimap. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rend)
    const_reverse_iterator crend();
    /// Inserts a new element into the container constructed in-place with the given args.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/emplace)
    iterator emplace(Args&&... args);
    /// Inserts a new element into the container as close as possible to the position just before hint.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the multimap.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/end)
    iterator end();
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
    iterator erase(iterator first, iterator last);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/get_allocator)
    allocator_type get_allocator();
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(value_type&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(P&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(iterator pos, const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(const_iterator pos, const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(const_iterator pos, value_type&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(const_iterator pos, P&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(node_type&& nh);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
    iterator insert(const_iterator pos, node_type&& nh);
    /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/key_comp)
    key_compare key_comp();
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/lower_bound)
    iterator lower_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/lower_bound)
    iterator lower_bound(const K& x);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
    void merge(std::map<Key, T, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
    void merge(std::map<Key, T, C2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
    void merge(std::multimap<Key, T, C2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
    void merge(std::multimap<Key, T, C2, Allocator>&& source);
    /// Returns a reverse iterator to the first element of the reversed multimap. It corresponds to the last element of the non-reversed multimap. If the multimap is empty, the returned iterator is equal to rend().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rbegin)
    reverse_iterator rbegin();
    /// Returns a reverse iterator to the element following the last element of the reversed multimap. It corresponds to the element preceding the first element of the non-reversed multimap. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rend)
    reverse_iterator rend();
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/swap)
    void swap(multimap& other);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/upper_bound)
    iterator upper_bound(const Key& key);
    /// 1,2) Returns an iterator pointing to the first element that is greater than key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/upper_bound)
    iterator upper_bound(const K& x);
    /// Returns a function object that compares objects of type std::multimap::value_type (key-value pairs) by using key_comp to compare the first components of the pairs.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/value_comp)
    std::multimap::value_compare value_comp();
  };
}
/// Qualify names in `std::pmr` after including `<map>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<map>`.
  namespace pmr {
    /// std::map is a sorted associative container that contains key-value pairs with unique keys. Keys are sorted by using the comparison function Compare. Search, removal, and insertion operations have logarithmic complexity. Maps are usually implemented as Red–black trees.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/map)
    class map {
      /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/at)
      T& at(const Key& key);
      /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/at)
      T& at(const K& x);
      /// Returns an iterator to the first element of the map.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/begin)
      iterator begin();
      /// Returns an iterator to the first element of the map.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the map.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/count)
      size_type count(const K& x);
      /// Returns a reverse iterator to the first element of the reversed map. It corresponds to the last element of the non-reversed map. If the map is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed map. It corresponds to the element preceding the first element of the non-reversed map. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rend)
      const_reverse_iterator crend();
      /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/emplace)
      std::pair<iterator, bool> emplace(Args&&... args);
      /// Inserts a new element into the container as close as possible to the position just before hint.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the map.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/end)
      iterator end();
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/get_allocator)
      allocator_type get_allocator();
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      std::pair<iterator, bool> insert(const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      std::pair<iterator, bool> insert(P&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      std::pair<iterator, bool> insert(value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      iterator insert(iterator pos, const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      iterator insert(const_iterator pos, const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      iterator insert(const_iterator pos, P&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      iterator insert(const_iterator pos, value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      insert_return_type insert(node_type&& nh);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert)
      iterator insert(const_iterator pos, node_type&& nh);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
      std::pair<iterator, bool> insert_or_assign(const Key& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
      std::pair<iterator, bool> insert_or_assign(Key&& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
      std::pair<iterator, bool> insert_or_assign(K&& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
      iterator insert_or_assign(const_iterator hint, const Key& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
      iterator insert_or_assign(const_iterator hint, Key&& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/insert_or_assign)
      iterator insert_or_assign(const_iterator hint, K&& k, M&& obj);
      /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/key_comp)
      key_compare key_comp();
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/lower_bound)
      iterator lower_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/lower_bound)
      iterator lower_bound(const K& x);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
      void merge(std::map<Key, T, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
      void merge(std::map<Key, T, C2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
      void merge(std::multimap<Key, T, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/merge)
      void merge(std::multimap<Key, T, C2, Allocator>&& source);
      /// Returns a reverse iterator to the first element of the reversed map. It corresponds to the last element of the non-reversed map. If the map is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed map. It corresponds to the element preceding the first element of the non-reversed map. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/rend)
      reverse_iterator rend();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/swap)
      void swap(map& other);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
      std::pair<iterator, bool> try_emplace(const Key& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
      std::pair<iterator, bool> try_emplace(Key&& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
      std::pair<iterator, bool> try_emplace(K&& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
      iterator try_emplace(const_iterator hint, const Key& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
      iterator try_emplace(const_iterator hint, Key&& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/try_emplace)
      iterator try_emplace(const_iterator hint, K&& k, Args&&... args);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/upper_bound)
      iterator upper_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/upper_bound)
      iterator upper_bound(const K& x);
      /// Returns a function object that compares objects of type std::map::value_type (key-value pairs) by using key_comp to compare the first components of the pairs.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/map/value_comp)
      std::map::value_compare value_comp();
    };
    /// std::multimap is an associative container that contains a sorted list of key-value pairs, while permitting multiple entries with the same key. Sorting is done according to the comparison function Compare, applied to the keys. Search, insertion, and removal operations have logarithmic complexity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap)
    class multimap {
      /// Returns an iterator to the first element of the multimap.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/begin)
      iterator begin();
      /// Returns an iterator to the first element of the multimap.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/begin)
      const_iterator cbegin();
      /// Returns an iterator to the element following the last element of the multimap.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/end)
      const_iterator cend();
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equivalent to the specified argument.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/count)
      size_type count(const K& x);
      /// Returns a reverse iterator to the first element of the reversed multimap. It corresponds to the last element of the non-reversed multimap. If the multimap is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rbegin)
      const_reverse_iterator crbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed multimap. It corresponds to the element preceding the first element of the non-reversed multimap. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rend)
      const_reverse_iterator crend();
      /// Inserts a new element into the container constructed in-place with the given args.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/emplace)
      iterator emplace(Args&&... args);
      /// Inserts a new element into the container as close as possible to the position just before hint.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the multimap.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/end)
      iterator end();
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// Returns a range containing all elements with the given key in the container. The range is defined by two iterators, one pointing to the first element that is not less than key and another pointing to the first element greater than key. Alternatively, the first iterator may be obtained with lower_bound(), and the second with upper_bound().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
      iterator erase(iterator first, iterator last);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container. The order of the remaining equivalent elements is preserved.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/get_allocator)
      allocator_type get_allocator();
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(value_type&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(P&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(iterator pos, const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(const_iterator pos, const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(const_iterator pos, value_type&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(const_iterator pos, P&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(node_type&& nh);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/insert)
      iterator insert(const_iterator pos, node_type&& nh);
      /// Returns the function object that compares the keys, which is a copy of this container's constructor argument comp.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/key_comp)
      key_compare key_comp();
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/lower_bound)
      iterator lower_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is not less than (i.e. greater or equal to) key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/lower_bound)
      iterator lower_bound(const K& x);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
      void merge(std::map<Key, T, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
      void merge(std::map<Key, T, C2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
      void merge(std::multimap<Key, T, C2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the comparison object of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/merge)
      void merge(std::multimap<Key, T, C2, Allocator>&& source);
      /// Returns a reverse iterator to the first element of the reversed multimap. It corresponds to the last element of the non-reversed multimap. If the multimap is empty, the returned iterator is equal to rend().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rbegin)
      reverse_iterator rbegin();
      /// Returns a reverse iterator to the element following the last element of the reversed multimap. It corresponds to the element preceding the first element of the non-reversed multimap. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/rend)
      reverse_iterator rend();
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/swap)
      void swap(multimap& other);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/upper_bound)
      iterator upper_bound(const Key& key);
      /// 1,2) Returns an iterator pointing to the first element that is greater than key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/upper_bound)
      iterator upper_bound(const K& x);
      /// Returns a function object that compares objects of type std::multimap::value_type (key-value pairs) by using key_comp to compare the first components of the pairs.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/multimap/value_comp)
      std::multimap::value_compare value_comp();
    };
  }
}
