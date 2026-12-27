-- Corrige compartilhamento convidado de eventos sem equipe vinculada.
-- bcm_event_shares.team_name é NOT NULL, mas team_id é opcional no evento.
-- O gatilho mantém o RPC bcm_create_event_share compatível com ambos os casos.

create or replace function public.bcm_event_shares_fill_team_name()
returns trigger
language plpgsql
as $$
begin
  new.team_name := coalesce(nullif(btrim(new.team_name), ''), 'Sem equipe');
  return new;
end;
$$;

drop trigger if exists bcm_event_shares_fill_team_name on public.bcm_event_shares;

create trigger bcm_event_shares_fill_team_name
before insert or update of team_name
on public.bcm_event_shares
for each row
execute function public.bcm_event_shares_fill_team_name();
