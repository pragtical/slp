/// Qualify names in `std` after including `<unordered_set>`.
namespace std {
  /// std::unordered_multiset is an associative container that contains set of possibly non-unique objects of type Key. Search, insertion, and removal have average constant-time complexity.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset)
  class unordered_multiset {
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/begin2)
    local_iterator begin(size_type n);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket)
    size_type bucket(const Key& key);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket)
    size_type bucket(const K& x);
    /// Returns the number of buckets in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket_count)
    size_type bucket_count();
    /// Returns the number of elements in the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket_size)
    size_type bucket_size(size_type n);
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/begin2)
    const_local_iterator cbegin(size_type n);
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/end2)
    const_local_iterator cend(size_type n);
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equal to the specified argument key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equal to the specified argument key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/count)
    size_type count(const K& x);
    /// Inserts a new element into the container constructed in-place with the given args.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/emplace)
    iterator emplace(Args&&... args);
    /// Inserts a new element into the container, using hint as a suggestion where the element should go.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/end2)
    local_iterator end(size_type n);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/get_allocator)
    allocator_type get_allocator();
    /// Returns the function that hashes the keys.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/hash_function)
    hasher hash_function();
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    iterator insert(const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    iterator insert(value_type&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    iterator insert(const_iterator hint, const value_type& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    iterator insert(const_iterator hint, value_type&& value);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    iterator insert(node_type&& nh);
    /// Inserts element(s) into the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
    iterator insert(const_iterator hint, node_type&& nh);
    /// Returns the function that compares keys for equality.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/key_eq)
    key_equal key_eq();
    /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/load_factor)
    float load_factor();
    /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_bucket_count)
    size_type max_bucket_count();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_load_factor)
    float max_load_factor();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_load_factor)
    void max_load_factor(float ml);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
    void merge(std::unordered_set<Key, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
    void merge(std::unordered_set<Key, H2, P2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
    void merge(std::unordered_multiset<Key, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
    void merge(std::unordered_multiset<Key, H2, P2, Allocator>&& source);
    /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/rehash)
    void rehash(size_type count);
    /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/reserve)
    void reserve(size_type count);
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/swap)
    void swap(unordered_multiset& other);
  };
  /// std::unordered_set is an associative container that contains a set of unique objects of type Key. Search, insertion, and removal have average constant-time complexity.
  /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set)
  class unordered_set {
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/begin2)
    local_iterator begin(size_type n);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket)
    size_type bucket(const Key& key);
    /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket)
    size_type bucket(const K& x);
    /// Returns the number of buckets in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket_count)
    size_type bucket_count();
    /// Returns the number of elements in the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket_size)
    size_type bucket_size(size_type n);
    /// Returns an iterator to the first element of the bucket with index n.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/begin2)
    const_local_iterator cbegin(size_type n);
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/end2)
    const_local_iterator cend(size_type n);
    /// Erases all elements from the container. After this call, size() returns zero.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/clear)
    void clear();
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/contains)
    bool contains(const Key& key);
    /// Checks if there is an element with key equivalent to key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/contains)
    bool contains(const K& x);
    /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/count)
    size_type count(const Key& key);
    /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/count)
    size_type count(const K& x);
    /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/emplace)
    std::pair<iterator, bool> emplace(Args&&... args);
    /// Inserts a new element into the container, using hint as a suggestion where the element should go.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/emplace_hint)
    iterator emplace_hint(const_iterator hint, Args&&... args);
    /// Checks if the container has no elements, i.e. whether begin() == end().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/empty)
    bool empty();
    /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/end2)
    local_iterator end(size_type n);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/equal_range)
    std::pair<iterator, iterator> equal_range(const Key& key);
    /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/equal_range)
    std::pair<iterator, iterator> equal_range(const K& x);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
    iterator erase(iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
    iterator erase(const_iterator pos);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
    iterator erase(const_iterator first, const_iterator last);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
    size_type erase(const Key& key);
    /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
    size_type erase(K&& x);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/extract)
    node_type extract(const_iterator position);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/extract)
    node_type extract(const Key& k);
    /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/extract)
    node_type extract(K&& x);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/find)
    iterator find(const Key& key);
    /// 1,2) Finds an element with key equivalent to key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/find)
    iterator find(const K& x);
    /// Returns the allocator associated with the container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/get_allocator)
    allocator_type get_allocator();
    /// Returns the function that hashes the keys.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/hash_function)
    hasher hash_function();
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    std::pair<iterator,bool> insert(const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    std::pair<iterator,bool> insert(value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    iterator insert(const_iterator hint, const value_type& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    iterator insert(const_iterator hint, value_type&& value);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    void insert(InputIt first, InputIt last);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    void insert(std::initializer_list<value_type> ilist);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    insert_return_type insert(node_type&& nh);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    iterator insert(const_iterator hint, node_type&& nh);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    std::pair<iterator, bool> insert(K&& obj);
    /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
    iterator insert(const_iterator hint, K&& obj);
    /// Returns the function that compares keys for equality.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/key_eq)
    key_equal key_eq();
    /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/load_factor)
    float load_factor();
    /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_bucket_count)
    size_type max_bucket_count();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_load_factor)
    float max_load_factor();
    /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_load_factor)
    void max_load_factor(float ml);
    /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_size)
    size_type max_size();
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
    void merge(std::unordered_set<Key, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
    void merge(std::unordered_set<Key, H2, P2, Allocator>&& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
    void merge(std::unordered_multiset<Key, H2, P2, Allocator>& source);
    /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
    void merge(std::unordered_multiset<Key, H2, P2, Allocator>&& source);
    /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/rehash)
    void rehash(size_type count);
    /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/reserve)
    void reserve(size_type count);
    /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/size)
    size_type size();
    /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/swap)
    void swap(unordered_set& other);
  };
}
/// Qualify names in `std::pmr` after including `<unordered_set>`.
namespace std {
  /// Qualify names in `std::pmr` after including `<unordered_set>`.
  namespace pmr {
    /// std::unordered_multiset is an associative container that contains set of possibly non-unique objects of type Key. Search, insertion, and removal have average constant-time complexity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset)
    class unordered_multiset {
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/begin2)
      local_iterator begin(size_type n);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket)
      size_type bucket(const Key& key);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket)
      size_type bucket(const K& x);
      /// Returns the number of buckets in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket_count)
      size_type bucket_count();
      /// Returns the number of elements in the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/bucket_size)
      size_type bucket_size(size_type n);
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/begin2)
      const_local_iterator cbegin(size_type n);
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/end2)
      const_local_iterator cend(size_type n);
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equal to the specified argument key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equal to the specified argument key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/count)
      size_type count(const K& x);
      /// Inserts a new element into the container constructed in-place with the given args.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/emplace)
      iterator emplace(Args&&... args);
      /// Inserts a new element into the container, using hint as a suggestion where the element should go.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/end2)
      local_iterator end(size_type n);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key. If there are several elements with the requested key in the container, any of them may be returned.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/get_allocator)
      allocator_type get_allocator();
      /// Returns the function that hashes the keys.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/hash_function)
      hasher hash_function();
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      iterator insert(const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      iterator insert(value_type&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      iterator insert(const_iterator hint, const value_type& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      iterator insert(const_iterator hint, value_type&& value);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      iterator insert(node_type&& nh);
      /// Inserts element(s) into the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/insert)
      iterator insert(const_iterator hint, node_type&& nh);
      /// Returns the function that compares keys for equality.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/key_eq)
      key_equal key_eq();
      /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/load_factor)
      float load_factor();
      /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_bucket_count)
      size_type max_bucket_count();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_load_factor)
      float max_load_factor();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_load_factor)
      void max_load_factor(float ml);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
      void merge(std::unordered_set<Key, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
      void merge(std::unordered_set<Key, H2, P2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
      void merge(std::unordered_multiset<Key, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/merge)
      void merge(std::unordered_multiset<Key, H2, P2, Allocator>&& source);
      /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/rehash)
      void rehash(size_type count);
      /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/reserve)
      void reserve(size_type count);
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_multiset/swap)
      void swap(unordered_multiset& other);
    };
    /// std::unordered_set is an associative container that contains a set of unique objects of type Key. Search, insertion, and removal have average constant-time complexity.
    /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set)
    class unordered_set {
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/begin2)
      local_iterator begin(size_type n);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket)
      size_type bucket(const Key& key);
      /// Returns the index of the bucket for key key. Elements (if any) with keys equivalent to key are always found in this bucket.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket)
      size_type bucket(const K& x);
      /// Returns the number of buckets in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket_count)
      size_type bucket_count();
      /// Returns the number of elements in the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/bucket_size)
      size_type bucket_size(size_type n);
      /// Returns an iterator to the first element of the bucket with index n.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/begin2)
      const_local_iterator cbegin(size_type n);
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/end2)
      const_local_iterator cend(size_type n);
      /// Erases all elements from the container. After this call, size() returns zero.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/clear)
      void clear();
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/contains)
      bool contains(const Key& key);
      /// Checks if there is an element with key equivalent to key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/contains)
      bool contains(const K& x);
      /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/count)
      size_type count(const Key& key);
      /// Returns the number of elements with key that compares equal to the specified argument key, which is either ​0​ or 1 since this container does not allow duplicates.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/count)
      size_type count(const K& x);
      /// Inserts a new element into the container constructed in-place with the given args, if there is no element with the key in the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/emplace)
      std::pair<iterator, bool> emplace(Args&&... args);
      /// Inserts a new element into the container, using hint as a suggestion where the element should go.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/emplace_hint)
      iterator emplace_hint(const_iterator hint, Args&&... args);
      /// Checks if the container has no elements, i.e. whether begin() == end().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/empty)
      bool empty();
      /// Returns an iterator to the element following the last element of the bucket with index n. This element acts as a placeholder, attempting to access it results in undefined behavior.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/end2)
      local_iterator end(size_type n);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/equal_range)
      std::pair<iterator, iterator> equal_range(const Key& key);
      /// 1,2) Returns a range containing all elements with key key in the container. The range is defined by two iterators, the first pointing to the first element of the wanted range and the second pointing past the last element of the range.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/equal_range)
      std::pair<iterator, iterator> equal_range(const K& x);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
      iterator erase(iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
      iterator erase(const_iterator pos);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
      iterator erase(const_iterator first, const_iterator last);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
      size_type erase(const Key& key);
      /// Removes specified elements from the container. The order of the remaining elements is preserved. (This makes it possible to erase individual elements while iterating through the container.)
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/erase)
      size_type erase(K&& x);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/extract)
      node_type extract(const_iterator position);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/extract)
      node_type extract(const Key& k);
      /// Unlinks the node that contains the element pointed to by position and returns a node handle that owns it.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/extract)
      node_type extract(K&& x);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/find)
      iterator find(const Key& key);
      /// 1,2) Finds an element with key equivalent to key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/find)
      iterator find(const K& x);
      /// Returns the allocator associated with the container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/get_allocator)
      allocator_type get_allocator();
      /// Returns the function that hashes the keys.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/hash_function)
      hasher hash_function();
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      std::pair<iterator,bool> insert(const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      std::pair<iterator,bool> insert(value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      iterator insert(const_iterator hint, const value_type& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      iterator insert(const_iterator hint, value_type&& value);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      void insert(InputIt first, InputIt last);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      void insert(std::initializer_list<value_type> ilist);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      insert_return_type insert(node_type&& nh);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      iterator insert(const_iterator hint, node_type&& nh);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      std::pair<iterator, bool> insert(K&& obj);
      /// Inserts element(s) into the container, if the container doesn't already contain an element with an equivalent key.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/insert)
      iterator insert(const_iterator hint, K&& obj);
      /// Returns the function that compares keys for equality.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/key_eq)
      key_equal key_eq();
      /// Returns the average number of elements per bucket, that is, size() divided by bucket_count().
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/load_factor)
      float load_factor();
      /// Returns the maximum number of buckets the container is able to hold due to system or library implementation limitations.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_bucket_count)
      size_type max_bucket_count();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_load_factor)
      float max_load_factor();
      /// Manages the maximum load factor (number of elements per bucket). The container automatically increases the number of buckets if the load factor exceeds this threshold.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_load_factor)
      void max_load_factor(float ml);
      /// Returns the maximum number of elements the container is able to hold due to system or library implementation limitations, i.e. std::distance(begin(), end()) for the largest container.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/max_size)
      size_type max_size();
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
      void merge(std::unordered_set<Key, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
      void merge(std::unordered_set<Key, H2, P2, Allocator>&& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
      void merge(std::unordered_multiset<Key, H2, P2, Allocator>& source);
      /// Attempts to extract ("splice") each element in source and insert it into *this using the hash function and key equality predicate of *this. 
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/merge)
      void merge(std::unordered_multiset<Key, H2, P2, Allocator>&& source);
      /// Changes the number of buckets to a value n that is not less than count and satisfies n >= size() / max_load_factor(), then rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/rehash)
      void rehash(size_type count);
      /// Sets the number of buckets to the number needed to accommodate at least count elements without exceeding maximum load factor and rehashes the container, i.e. puts the elements into appropriate buckets considering that total number of buckets has changed. Effectively calls rehash(std::ceil(count / max_load_factor())).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/reserve)
      void reserve(size_type count);
      /// Returns the number of elements in the container, i.e. std::distance(begin(), end()).
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/size)
      size_type size();
      /// Exchanges the contents of the container with those of other. Does not invoke any move, copy, or swap operations on individual elements.
      /// [cppreference](https://en.cppreference.com/w/cpp/container/unordered_set/swap)
      void swap(unordered_set& other);
    };
  }
}
