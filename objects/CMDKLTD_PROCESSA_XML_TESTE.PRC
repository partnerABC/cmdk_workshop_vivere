CREATE OR REPLACE PROCEDURE CMDKLTD_PROCESSA_XML_TESTE(
    p_xml IN CLOB
) AS
BEGIN

    DBMS_OUTPUT.PUT_LINE('Tamanho do XML: ' || DBMS_LOB.GETLENGTH(p_xml));

    DECLARE
        v_xml XMLTYPE;
    BEGIN
        v_xml := XMLTYPE(p_xml);
        DBMS_OUTPUT.PUT_LINE('Root element: ' || v_xml.getRootElement());
    END;
END;
/