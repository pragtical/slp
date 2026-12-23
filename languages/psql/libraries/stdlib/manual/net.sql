-- Creates an abbreviated display format as text. (The result is the same as the inet output function produces; it is “abbreviated” only in comparison to the result of an explicit cast to text, which for historical reasons will never suppress the netmask part.)
-- `abbrev(inet '10.1.0.0/32') → 10.1.0.0`
CREATE FUNCTION abbrev( inet ) RETURNS text;

-- Creates an abbreviated display format as text. (The abbreviation consists of dropping all-zero octets to the right of the netmask; more examples are in Table 8.22.)
-- `abbrev(cidr '10.1.0.0/16') → 10.1/16`
CREATE FUNCTION abbrev( cidr ) RETURNS text;

-- Computes the broadcast address for the address's network.
-- `broadcast(inet '192.168.1.5/24') → 192.168.1.255/24`
CREATE FUNCTION broadcast( inet ) RETURNS inet;

-- Returns the address's family: 4 for IPv4, 6 for IPv6.
-- `family(inet '::1') → 6`
CREATE FUNCTION family( inet ) RETURNS integer;

-- Returns the IP address as text, ignoring the netmask.
-- `host(inet '192.168.1.0/24') → 192.168.1.0`
CREATE FUNCTION host( inet ) RETURNS text;

-- Computes the host mask for the address's network.
-- `hostmask(inet '192.168.23.20/30') → 0.0.0.3`
CREATE FUNCTION hostmask( inet ) RETURNS inet;

-- Computes the smallest network that includes both of the given networks.
-- `inet_merge(inet '192.168.1.5/24', inet '192.168.2.5/24') → 192.168.0.0/22`
CREATE FUNCTION inet_merge( inet, inet ) RETURNS cidr;

-- Tests whether the addresses belong to the same IP family.
-- `inet_same_family(inet '192.168.1.5/24', inet '::1') → f`
CREATE FUNCTION inet_same_family( inet, inet ) RETURNS boolean;

-- Returns the netmask length in bits.
-- `masklen(inet '192.168.1.5/24') → 24`
CREATE FUNCTION masklen( inet ) RETURNS integer;

-- Computes the network mask for the address's network.
-- `netmask(inet '192.168.1.5/24') → 255.255.255.0`
CREATE FUNCTION netmask( inet ) RETURNS inet;

-- Returns the network part of the address, zeroing out whatever is to the right of the netmask. (This is equivalent to casting the value to cidr.)
-- `network(inet '192.168.1.5/24') → 192.168.1.0/24`
CREATE FUNCTION network( inet ) RETURNS cidr;

-- Sets the netmask length for an inet value. The address part does not change.
-- `set_masklen(inet '192.168.1.5/24', 16) → 192.168.1.5/16`
CREATE FUNCTION set_masklen( inet, integer ) RETURNS inet;

-- Sets the netmask length for a cidr value. Address bits to the right of the new netmask are set to zero.
-- `set_masklen(cidr '192.168.1.0/24', 16) → 192.168.0.0/16`
CREATE FUNCTION set_masklen( cidr, integer ) RETURNS cidr;

-- Returns the unabbreviated IP address and netmask length as text. (This has the same result as an explicit cast to text.)
-- `text(inet '192.168.1.5') → 192.168.1.5/32`
CREATE FUNCTION text( inet ) RETURNS text;

-- Sets the last 3 bytes of the address to zero. The remaining prefix can be associated with a particular manufacturer (using data not included in PostgreSQL).
-- `trunc(macaddr '12:34:56:78:90:ab') → 12:34:56:00:00:00`
CREATE FUNCTION trunc( macaddr ) RETURNS macaddr;

-- Sets the last 5 bytes of the address to zero. The remaining prefix can be associated with a particular manufacturer (using data not included in PostgreSQL).
-- `trunc(macaddr8 '12:34:56:78:90:ab:cd:ef') → 12:34:56:00:00:00:00:00`
CREATE FUNCTION trunc( macaddr8 ) RETURNS macaddr8;

-- Sets the 7th bit of the address to one, creating what is known as modified EUI-64, for inclusion in an IPv6 address.
-- `macaddr8_set7bit(macaddr8 '00:34:56:ab:cd:ef') → 02:34:56:ff:fe:ab:cd:ef`
CREATE FUNCTION macaddr8_set7bit( macaddr8 ) RETURNS macaddr8;
