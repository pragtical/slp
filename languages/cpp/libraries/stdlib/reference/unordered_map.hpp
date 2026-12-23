/// Qualify names in `std` after including `<unordered_map>`.
namespace std {
  /// std::unordered_map is an associative container that contains key-value pairs with unique keys. Search, insertion, and removal of elements have average constant-time complexity.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map)
  class unordered_map {
    /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/at)
    T& at(const Key& key);
    /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/at)
    T& at(const K& x);
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/begin2)
    local_iterator begin(size_type n);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket)
    size_type bucket(const Key& key);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket)
    size_type bucket(const K& x);
    /// Returns the number of buckets in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket_count)
    size_type bucket_count();
    /// Returns the number of elements in the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket_size)
    size_type bucket_size(size_type n);
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/begin2)
    const_local_iterator cbegin(size_type n);
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/end2)
    const_local_iterator cend(size_type n);
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/count)
    size_type count(const K& x);
    /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/emplace)
    std::pair<iterator, bool> emplace(Args&&... args);
    /// Inserts a new element into the container, using hint as a suggestion where the element should go.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/end2)
    local_iterator end(size_type n);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/get_allocator)
    allocator_type get_allocator();
    /// Returns the function that hashes the keys.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/hash_function)
    hasher hash_function();
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    std::pair<iterator, bool> insert(const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    std::pair<iterator, bool> insert(value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    std::pair<iterator, bool> insert(P&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    iterator insert(const_iterator hint, const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    iterator insert(const_iterator hint, value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    iterator insert(const_iterator hint, P&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    insert_return_type insert(node_type&& nh);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
    iterator insert(const_iterator hint, node_type&& nh);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
    std::pair<iterator, bool> insert_or_assign(const Key& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
    std::pair<iterator, bool> insert_or_assign(Key&& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
    std::pair<iterator, bool> insert_or_assign(K&& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
    iterator insert_or_assign(const_iterator hint, const Key& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
    iterator insert_or_assign(const_iterator hint, Key&& k, M&& obj);
    /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
    iterator insert_or_assign(const_iterator hint, K&& k, M&& obj);
    /// Returns the function that compares keys for equality.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/key_eq)
    key_equal key_eq();
    /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/load_factor)
    float load_factor();
    /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_bucket_count)
    size_type max_bucket_count();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_load_factor)
    float max_load_factor();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_load_factor)
    void max_load_factor(float ml);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
    void merge(std::unordered_map<Key, T, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
    void merge(std::unordered_map<Key, T, H2, P2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
    void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
    void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>&& source);
    /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/rehash)
    void rehash(size_type count);
    /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/reserve)
    void reserve(size_type count);
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/swap)
    void swap(unordered_map& other);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
    std::pair<iterator, bool> try_emplace(const Key& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
    std::pair<iterator, bool> try_emplace(Key&& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
    std::pair<iterator, bool> try_emplace(K&& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
    iterator try_emplace(const_iterator hint, const Key& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
    iterator try_emplace(const_iterator hint, Key&& k, Args&&... args);
    /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
    iterator try_emplace(const_iterator hint, K&& k, Args&&... args);
  };
  /// std::unordered_multimap is an unordered associative container that supports equivalent keys (an unordered_multimap may contain multiple copies of each key value) and that associates values of another type with the keys. The unordered_multimap class supports forward iterators. Search, insertion, and removal have average constant-time complexity.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap)
  class unordered_multimap {
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/begin2)
    local_iterator begin(size_type n);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket)
    size_type bucket(const Key& key);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket)
    size_type bucket(const K& x);
    /// Returns the number of buckets in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket_count)
    size_type bucket_count();
    /// Returns the number of elements in the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket_size)
    size_type bucket_size(size_type n);
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/begin2)
    const_local_iterator cbegin(size_type n);
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/end2)
    const_local_iterator cend(size_type n);
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equal to the specified argument key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equal to the specified argument key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/count)
    size_type count(const K& x);
    /// Inserts a new element into the container constructed in-place with the given args.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/emplace)
    iterator emplace(Args&&... args);
    /// Inserts a new element into the container, using hint as a suggestion where the element should go.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/end2)
    local_iterator end(size_type n);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/get_allocator)
    allocator_type get_allocator();
    /// Returns the function that hashes the keys.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/hash_function)
    hasher hash_function();
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(value_type&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(P&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(const_iterator hint, const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(const_iterator hint, value_type&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(const_iterator hint, P&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(node_type&& nh);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
    iterator insert(const_iterator hint, node_type&& nh);
    /// Returns the function that compares keys for equality.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/key_eq)
    key_equal key_eq();
    /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/load_factor)
    float load_factor();
    /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_bucket_count)
    size_type max_bucket_count();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_load_factor)
    float max_load_factor();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_load_factor)
    void max_load_factor(float ml);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
    void merge(std::unordered_map<Key, T, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
    void merge(std::unordered_map<Key, T, H2, P2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
    void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
    void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>&& source);
    /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/rehash)
    void rehash(size_type count);
    /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/reserve)
    void reserve(size_type count);
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/swap)
    void swap(unordered_multimap& other);
  };
}
/// Qualify names in `std::pmr` after including `<unordered_map>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<unordered_map>`.
  namespace pmr {
    /// std::unordered_map is an associative container that contains key-value pairs with unique keys. Search, insertion, and removal of elements have average constant-time complexity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map)
    class unordered_map {
      /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/at)
      T& at(const Key& key);
      /// Returns a reference to the mapped value of the element with specified key. If no such element exists, an exception of type std::out_of_range is thrown.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/at)
      T& at(const K& x);
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/begin2)
      local_iterator begin(size_type n);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket)
      size_type bucket(const Key& key);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket)
      size_type bucket(const K& x);
      /// Returns the number of buckets in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket_count)
      size_type bucket_count();
      /// Returns the number of elements in the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/bucket_size)
      size_type bucket_size(size_type n);
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/begin2)
      const_local_iterator cbegin(size_type n);
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/end2)
      const_local_iterator cend(size_type n);
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/count)
      size_type count(const K& x);
      /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/emplace)
      std::pair<iterator, bool> emplace(Args&&... args);
      /// Inserts a new element into the container, using hint as a suggestion where the element should go.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/end2)
      local_iterator end(size_type n);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/get_allocator)
      allocator_type get_allocator();
      /// Returns the function that hashes the keys.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/hash_function)
      hasher hash_function();
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      std::pair<iterator, bool> insert(const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      std::pair<iterator, bool> insert(value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      std::pair<iterator, bool> insert(P&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      iterator insert(const_iterator hint, const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      iterator insert(const_iterator hint, value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      iterator insert(const_iterator hint, P&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      insert_return_type insert(node_type&& nh);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert)
      iterator insert(const_iterator hint, node_type&& nh);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
      std::pair<iterator, bool> insert_or_assign(const Key& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
      std::pair<iterator, bool> insert_or_assign(Key&& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
      std::pair<iterator, bool> insert_or_assign(K&& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
      iterator insert_or_assign(const_iterator hint, const Key& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
      iterator insert_or_assign(const_iterator hint, Key&& k, M&& obj);
      /// 1,4) If a key equivalent to k already exists in the container, assigns std::forward<M>(obj) to the mapped_type corresponding to the key k. If the key does not exist, inserts the new value as if by insert, constructing it from value_type(k, std::forward<M>(obj)).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/insert_or_assign)
      iterator insert_or_assign(const_iterator hint, K&& k, M&& obj);
      /// Returns the function that compares keys for equality.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/key_eq)
      key_equal key_eq();
      /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/load_factor)
      float load_factor();
      /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_bucket_count)
      size_type max_bucket_count();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_load_factor)
      float max_load_factor();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_load_factor)
      void max_load_factor(float ml);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
      void merge(std::unordered_map<Key, T, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
      void merge(std::unordered_map<Key, T, H2, P2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
      void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/merge)
      void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>&& source);
      /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/rehash)
      void rehash(size_type count);
      /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/reserve)
      void reserve(size_type count);
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/swap)
      void swap(unordered_map& other);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
      std::pair<iterator, bool> try_emplace(const Key& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
      std::pair<iterator, bool> try_emplace(Key&& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
      std::pair<iterator, bool> try_emplace(K&& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
      iterator try_emplace(const_iterator hint, const Key& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
      iterator try_emplace(const_iterator hint, Key&& k, Args&&... args);
      /// If a key equivalent to k already exists in the container, does nothing. Otherwise, inserts a new element into the container with key k and value constructed with args. In such case:
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_map/try_emplace)
      iterator try_emplace(const_iterator hint, K&& k, Args&&... args);
    };
    /// std::unordered_multimap is an unordered associative container that supports equivalent keys (an unordered_multimap may contain multiple copies of each key value) and that associates values of another type with the keys. The unordered_multimap class supports forward iterators. Search, insertion, and removal have average constant-time complexity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap)
    class unordered_multimap {
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/begin2)
      local_iterator begin(size_type n);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket)
      size_type bucket(const Key& key);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket)
      size_type bucket(const K& x);
      /// Returns the number of buckets in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket_count)
      size_type bucket_count();
      /// Returns the number of elements in the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/bucket_size)
      size_type bucket_size(size_type n);
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/begin2)
      const_local_iterator cbegin(size_type n);
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/end2)
      const_local_iterator cend(size_type n);
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equal to the specified argument key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equal to the specified argument key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/count)
      size_type count(const K& x);
      /// Inserts a new element into the container constructed in-place with the given args.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/emplace)
      iterator emplace(Args&&... args);
      /// Inserts a new element into the container, using hint as a suggestion where the element should go.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/end2)
      local_iterator end(size_type n);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/get_allocator)
      allocator_type get_allocator();
      /// Returns the function that hashes the keys.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/hash_function)
      hasher hash_function();
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(value_type&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(P&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(const_iterator hint, const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(const_iterator hint, value_type&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(const_iterator hint, P&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(node_type&& nh);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/insert)
      iterator insert(const_iterator hint, node_type&& nh);
      /// Returns the function that compares keys for equality.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/key_eq)
      key_equal key_eq();
      /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/load_factor)
      float load_factor();
      /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_bucket_count)
      size_type max_bucket_count();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_load_factor)
      float max_load_factor();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_load_factor)
      void max_load_factor(float ml);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
      void merge(std::unordered_map<Key, T, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
      void merge(std::unordered_map<Key, T, H2, P2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
      void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/merge)
      void merge(std::unordered_multimap<Key, T, H2, P2, Allocator>&& source);
      /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/rehash)
      void rehash(size_type count);
      /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/reserve)
      void reserve(size_type count);
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multimap/swap)
      void swap(unordered_multimap& other);
    };
  }
}
