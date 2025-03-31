
<%
Dim configData
Set configData = CreateObject("Scripting.Dictionary")

configData("DATABASE") = "hfbmovimentacao"
configData("UID") = "hfbmovimentacao"
configData("password") = "HFBmov@2025"
configData("server") = "10.21.88.12"


Dim conn
Dim wDataAtual, wHoraAtual, wDataAtualInvertida, wIPAtual


' Garante que configData existe
If Not IsObject(configData) Then
    Response.Write "{""sucesso"":false,""erro"":""configData não definido""}"
    Response.End
End If

function abre_conexao()
    On Error Resume Next
    
    ' Limpa erros anteriores
    Err.Clear
    
    ' Cria objeto de conexão
    Set conn = Server.CreateObject("ADODB.Connection")
    
    ' String de conexão garantida (use seus valores reais)
    Dim connString
    connString = "Provider=MSDASQL;Driver={MySQL ODBC 3.51 Driver};" & _
                "Server=10.21.88.12;" & _
                "Database=hfbmovimentacao;" & _
                "Uid=hfbmovimentacao;" & _
                "Pwd=HFBmov@2025;" & _
                "Option=3;"
    
    ' Abre conexão
    conn.Open connString
    conn.CommandTimeout = 2000
    
    ' Verifica erro
    If Err.Number <> 0 Then
        Response.Write "{""sucesso"":false,""erro"":""db.asp: " & Server.HTMLEncode(Err.Description) & """,""codigo"":" & Err.Number & "}"
        Response.End
    End If
    
    On Error GoTo 0
end function

function fecha_conexao()
    On Error Resume Next
    If IsObject(conn) Then
        conn.Close
        Set conn = Nothing
    End If
    On Error GoTo 0
end function


sub pega_data()
	Data = Now()
	Hora = Hour(Data)
	Hora = Right("0" & Hora, 2)
	Min = Minute(Data)
	Min = Right("0" & Min, 2)
	wHoraAtual = Hora & ":" & Min
	Segundo = Second(Data)

	sData = Date()
	sData = Split(sData, "/", -1, 1)
	sData(0) = Right("0" & sData(0), 2)
	sData(1) = Right("0" & sData(1), 2)
	wDataAtual = sData(0) & "/" & sData(1) & "/" & sData(2)
	wDataAtualInvertida = sData(2) & "/" & sData(1)& "/" & sData(0)
	
	wIPAtual=Request.ServerVariables("REMOTE_ADDR")
end sub	

Function GerarID(codigo_paciente)
    Dim timestamp, randomPart
    
    ' Adiciona um timestamp para garantir unicidade
    timestamp = CStr(DatePart("yyyy", Now)) & _
               CStr(DatePart("m", Now)) & _
               CStr(DatePart("d", Now)) & _
               CStr(DatePart("h", Now)) & _
               CStr(DatePart("n", Now)) & _
               CStr(DatePart("s", Now)) ' Obtém a data/hora atual no formato yyyymmddhhmmss
    
    randomPart = Right("0000" & CStr(Int((9999 * Rnd) + 1000)), 4) ' Gera um número aleatório de 4 dígitos
    
    ' Combina o código do paciente com o timestamp e o número aleatório
    GerarID = "T_" & codigo_paciente & "_" & timestamp & randomPart ' Exemplo: "PAC_12345_202503191230451234"
End Function

Function PegarDataAtual()
	PegarDataAtual = Day(Now) & "-" & Month(Now) & "-" & Year(Now)
End Function

Function PegarHoraAtual()
	PegarHoraAtual = Right("00" & Hour(Now), 2) & ":" & Right("00" & Minute(Now), 2) & ":" & Right("00" & Second(Now), 2)
End Function

%>

