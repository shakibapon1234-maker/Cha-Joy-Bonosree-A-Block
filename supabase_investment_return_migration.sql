-- Run this migration once in Supabase SQL Editor for an existing ledger.
-- Adds support for the 'investment_return' transaction type.

alter table public.ledger_entries
    drop constraint if exists ledger_entries_type_check;

alter table public.ledger_entries
    add constraint ledger_entries_type_check
    check (type in ('income', 'expense', 'transfer', 'investment_return'));
