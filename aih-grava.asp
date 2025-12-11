<%@LANGUAGE="VBSCRIPT" CODEPAGE="65001"%>
<!--#INCLUDE file="db.asp" -->
<!--#INCLUDE file="alert.asp" -->

<!DOCTYPE HTML>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="dist/css/hfb.css">

  <title>HFB WEB | Andamento Parecer</title>

</head>
<body>
<div class="wrapper">
<%
	abre_conexao()

        codigo = request.form("codigo")
		    sintomas = request.form("sintomas")
		    motiv_intern = request.form("motiv_intern")
		    result_exames = request.form("result_exames")
        diagno_inicial = request.form("diagno_inicial")
        cid_principal = request.form("cid_principal")
        cid_secundario = request.form("cid_secundario")
        cid_causas = request.form("cid_causas")
        descr_proc_solict = request.form("descr_proc_solict")
        cod_proc = request.form("cod_proc")
        clinica = request.form("clinica")
        carater_interna = request.form("carater_interna")
        doc_profic_solic = request.form("doc_profic_solic")
        nome_profi_solic = request.form("nome_profi_solic")
        data_solic = request.form("data_solic")
        hora_solic = request.form("hora_solic")
        tipo_de_acidente = request.form("tipo_de_acidente")
        cnpj_segura = request.form("cnpj_segura")
        num_bilhete = request.form("num_bilhete")
        serie = request.form("serie")
        cnpj_empresa = request.form("cnpj_empresa")
        cnae = request.form("cnae")
        cbor = request.form("cbor")
        vinculo_previdencia = request.form("vinculo_previdencia")
        nome_profi_autori = request.form("nome_profi_autori")
        cod_orgao = request.form("cod_orgao")
        doc_profi = request.form("doc_profi")
        num_doc_autor = request.form("num_doc_autor")
        data_autor = request.form("data_autor")
        hora_autor = request.form("hora_autor")
        nume_autiriza_inter = request.form("nume_autiriza_inter")
        
        if num_doc_autor = "" then 
        num_doc_autor="0"
        end if
        if data_autor = "" then 
        data_autor="-"
        end if
        if nume_autiriza_inter = "" then 
        nume_autiriza_inter="-"
        end if
        if vinculo_previdencia = "" then 
        vinculo_previdencia="-"
        end if
        if nome_profi_autori = "" then 
        nome_profi_autori="-"
        end if
        if cod_orgao = "" then 
        cod_orgao="-"
        end if
        if doc_profi = "" then 
        doc_profi="-"
        end if
        if cid_secundario = "" then 
        cid_secundario="-"
        end if
        if cid_causas = "" then 
        cid_causas="-"
        end if
        if tipo_de_acidente = "" then 
        tipo_de_acidente="-"
        end if
        if cnpj_segura = "" then 
        cnpj_segura="0"
        end if
        if num_bilhete = "" then 
        num_bilhete="-"
        end if
        if serie = "" then 
        serie="-"
        end if
        if cnpj_empresa = "" then 
        cnpj_empresa="0"
        end if
        if cnae = "" then 
        cnae="-"
        end if
        if cbor = "" then 
        cbor="-"
        end if

        

        sqlstmt = "INSERT INTO aih (boletim, sintomas, motiv_intern, result_exames, diagno_inicial, cid_principal, cid_secundario, cid_causas, descr_proc_solict, cod_proc, clinica, " & _
            "carater_interna, doc_profic_solic, nome_profi_solic, data_solic, hora_solic, tipo_de_acidente, cnpj_seguradora, num_bilhete, serie, cnpj_empresa, cnae, cbor, " & _
            "vinculo_previdencia, nome_profi_autori, cod_orgao, doc_profi, num_doc_autor, data_autor, hora_autor, nume_autiriza_inter) VALUES (" & codigo & ", " & _
            "'" & sintomas & "', '" & motiv_intern & "', '" & result_exames & "', '" & diagno_inicial & "', " & _
            "'" & cid_principal & "', '" & cid_secundario & "', '" & cid_causas & "', '" & descr_proc_solict & "', '" & cod_proc & "', '" & clinica & "', " & _
            "'" & carater_interna & "', '" & doc_profic_solic & "', '" & nome_profi_solic & "', '" & data_solic & "',  '" & hora_solic & "','" & tipo_de_acidente & "', " & _
            "'" & cnpj_segura & "', '" & num_bilhete & "', '" & serie & "', '" & cnpj_empresa & "', '" & cnae & "', '" & cbor & "', " & _
            "'" & vinculo_previdencia & "', '" & nome_profi_autori & "', '" & cod_orgao & "', '" & doc_profi & "', '" & num_doc_autor & "', '" & data_autor & "','" & hora_autor & "', '" & nume_autiriza_inter & "')"

        response.write sqlstmt & "<br>"
        set rsquery = conn.execute(sqlstmt)
        
        showAlertAndGoTo "salvo!","aih-imprimir.asp?blt=" & codigo	
		


	fecha_conexao()
%>
</body>
</html>