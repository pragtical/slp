"""
Import `asyncio.constants` to access `LOG_THRESHOLD_FOR_CONNLOST_WRITES`, `ACCEPT_RETRY_DELAY`, `DEBUG_STACK_DEPTH`, `SSL_HANDSHAKE_TIMEOUT`.
"""

LOG_THRESHOLD_FOR_CONNLOST_WRITES: int
"""
Declared as `LOG_THRESHOLD_FOR_CONNLOST_WRITES = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

ACCEPT_RETRY_DELAY: int
"""
Declared as `ACCEPT_RETRY_DELAY = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG_STACK_DEPTH: int
"""
Declared as `DEBUG_STACK_DEPTH = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_HANDSHAKE_TIMEOUT: float
"""
Reference `asyncio.constants.SSL_HANDSHAKE_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio.constants, 'SSL_HANDSHAKE_TIMEOUT')` on other platforms.
"""

SENDFILE_FALLBACK_READBUFFER_SIZE: int
"""
Declared as `SENDFILE_FALLBACK_READBUFFER_SIZE = 262144`. Use the symbolic name because values can differ between platforms or releases.
"""

SSL_SHUTDOWN_TIMEOUT: float
"""
Reference `asyncio.constants.SSL_SHUTDOWN_TIMEOUT` by name instead of assuming a particular numeric value. Check availability with `hasattr(asyncio.constants, 'SSL_SHUTDOWN_TIMEOUT')` on other platforms.
"""

FLOW_CONTROL_HIGH_WATER_SSL_READ: int
"""
Declared as `FLOW_CONTROL_HIGH_WATER_SSL_READ = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

FLOW_CONTROL_HIGH_WATER_SSL_WRITE: int
"""
Declared as `FLOW_CONTROL_HIGH_WATER_SSL_WRITE = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

THREAD_JOIN_TIMEOUT: int
"""
Declared as `THREAD_JOIN_TIMEOUT = 300`. Use the symbolic name because values can differ between platforms or releases.
"""
