<%
    sub showAlertAndGoTo(message, locationHref)
        response.Write("<script>")
        response.Write("window.alert ('" & message & "');")
        response.Write("window.location.href='" & locationHref & "';")
        response.Write("</script>")
    end sub

    sub showAlertAndReturn(message)
        response.Write("<script>")
        response.Write("window.alert ('" & message & "');")
		response.Write("window.history.go(-1);")
        response.Write("</script>")
    end sub
%>