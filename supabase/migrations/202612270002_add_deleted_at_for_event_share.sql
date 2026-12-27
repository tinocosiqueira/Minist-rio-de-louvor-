-- Compatibilidade para as funções de compartilhamento e sincronização de exclusões.
-- Algumas instalações antigas não possuem deleted_at em todas as tabelas do evento.
-- IF EXISTS/IF NOT EXISTS torna a migração segura para esquemas já atualizados.

alter table if exists public.bcm_events
  add column if not exists deleted_at timestamptz;

alter table if exists public.bcm_event_songs
  add column if not exists deleted_at timestamptz;

alter table if exists public.bcm_event_shares
  add column if not exists deleted_at timestamptz;

alter table if exists public.bcm_user_playlists
  add column if not exists deleted_at timestamptz;

alter table if exists public.bcm_user_songs
  add column if not exists deleted_at timestamptz;

alter table if exists public.bcm_user_song_versions
  add column if not exists deleted_at timestamptz;
