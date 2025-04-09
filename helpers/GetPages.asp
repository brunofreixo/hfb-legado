<%
Function GetAspFiles()
    Dim objFSO, objFolder, objFile, strPath, fileList

    ' Define o caminho do diretório onde os arquivos .asp estão
    strPath = Server.MapPath("../") ' Diretório raiz da aplicação

    ' Cria o objeto FileSystemObject
    Set objFSO = Server.CreateObject("Scripting.FileSystemObject")

    ' Inicializa a variável para armazenar os arquivos
    fileList = ""

    ' Verifica se o diretório existe
    If objFSO.FolderExists(strPath) Then
    
        ' Obtém a referência para o diretório
        Set objFolder = objFSO.GetFolder(strPath)

        ' Percorre todos os arquivos do diretório
        For Each objFile In objFolder.Files
            ' Verifica se a extensão do arquivo é .asp
            If LCase(Right(objFile.Name, 4)) = ".asp" Then
                fileList = fileList & "<option value='" & objFile.Name & "'>" & objFile.Name & "</option>"
            End If
        Next

        ' Libera o objeto
        Set objFolder = Nothing
    Else
        fileList = "<option value=''>Diretório não encontrado</option>"
    End If

    ' Libera os objetos
    Set objFSO = Nothing

    ' Retorna a lista de opções
    GetAspFiles = fileList
End Function
%>