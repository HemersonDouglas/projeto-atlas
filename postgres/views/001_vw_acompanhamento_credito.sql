CREATE OR REPLACE VIEW operacao.vw_acompanhamento_credito AS
SELECT 
    cli.nome_cliente,
    sc.valor_solicitado,
    pr.valor_aprovado,
    ct.valor_contratado, 
    COALESCE(SUM(lb.valor_liberado), 0) AS valor_liberado
FROM cadastro.cliente cli
INNER JOIN comercial.solicitacao_credito sc 
    ON cli.id_cliente = sc.id_cliente 
LEFT JOIN credito.processo pr 
    ON sc.id_solicitacao = pr.id_solicitacao 
LEFT JOIN operacao.contrato ct 
    ON ct.id_processo = pr.id_processo 
LEFT JOIN operacao.operacao op 
    ON ct.id_contrato = op.id_contrato 
LEFT JOIN operacao.liberacao lb 
    ON op.id_operacao = lb.id_operacao 
GROUP BY
    cli.nome_cliente,
    sc.valor_solicitado,
    pr.valor_aprovado,
    ct.valor_contratado;