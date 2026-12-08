#include <stddef.h>
#include <stdint.h>

extern "C" size_t _ZNSt3__113__hash_memoryEPKvm(const void* p, size_t n) {
    const uint8_t* b = static_cast<const uint8_t*>(p);
    uint64_t h = 1469598103934665603ULL;  // FNV-1a
    while (n--) h = (h ^ *b++) * 1099511628211ULL;
    return h;
}
