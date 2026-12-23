package kotlin.native.ref

/** Creates a Cleaner object that runs cleanupAction with given resource some time after its deallocation. */
fun <T> createCleaner(resource: T, cleanupAction: (resource: T) -> Unit): Cleaner
