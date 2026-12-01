-- =====================================================================
-- SIGEFS - Tópico 1: Criação do banco de dados
--
-- Executado automaticamente na PRIMEIRA inicialização do container,
-- logo depois de a imagem oficial criar o banco "sigefs" (POSTGRES_DB).
-- Os arquivos desta pasta rodam em ordem alfabética, por isso o prefixo
-- numérico: 00 (configuração), 01 (tabelas), 02 (inserts).
-- =====================================================================

-- Fuso horário padrão das sessões. As tabelas usam TIMESTAMP sem fuso com
-- DEFAULT CURRENT_TIMESTAMP; sem isto os horários seriam gravados em UTC.
ALTER DATABASE sigefs SET timezone TO 'America/Sao_Paulo';

-- Datas exibidas em ISO (AAAA-MM-DD); datas ambíguas digitadas como
-- '25/11/2026' são interpretadas no padrão brasileiro (dia/mês/ano).
ALTER DATABASE sigefs SET datestyle TO 'ISO, DMY';

COMMENT ON DATABASE sigefs IS
    'SIGEFS - Sistema Integrado de Gestão de Franquias de Supermercado';
