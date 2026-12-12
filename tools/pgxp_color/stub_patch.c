/* The harnesses link PGXP and the GTE without the full PSX core. */
#include <boolean.h>
#include "../../mednafen/psx/psx_mem.h"
#include "../../patch_manager/patch_manager.h"

/* No game patch is active unless a check maps patch memory. */
MultiAccessSizeMem *PatchMem = NULL;
MultiAccessSizeMem *MainRAM = NULL;

int patch_manager_winding_available(const uint8_t *ram)
{
   (void)ram;
   return 0;
}

void patch_manager_winding_used(uint8_t *ram)
{
   (void)ram;
}
