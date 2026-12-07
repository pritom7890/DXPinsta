typedef void *(*vm_get_sym_entry_t)(char *symbol);
vm_get_sym_entry_t vm_get_sym_entry;

extern void vm_main(void);

void gcc_entry(unsigned int entry,
               unsigned int init_array_start,
               unsigned int count)
{
    vm_get_sym_entry = (vm_get_sym_entry_t)entry;
    (void)init_array_start;  /* C only: no constructors run */
    (void)count;
    vm_main();
}
