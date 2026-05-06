-- Atividade 1: VIEW
CREATE OR REPLACE VIEW active_users_view AS
SELECT id, name, email
FROM users
WHERE active = true;


-- Atividade 2: FUNCTION
CREATE OR REPLACE FUNCTION check_user_status(p_id INT)
RETURNS TEXT AS $$
DECLARE
    v_active BOOLEAN;
BEGIN
    SELECT active INTO v_active
    FROM users
    WHERE id = p_id;

    IF NOT FOUND THEN
        RETURN 'Usuário não encontrado';
    ELSIF v_active THEN
        RETURN 'Usuário ativo';
    ELSE
        RETURN 'Usuário inativo';
    END IF;
END;
$$ LANGUAGE plpgsql;
