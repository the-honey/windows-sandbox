Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
scoop install git
scoop bucket add extras

[Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
$Template = [Windows.UI.Notifications.ToastNotificationManager]::GetTemplateContent([Windows.UI.Notifications.ToastTemplateType]::ToastText02)
$TextNodes = $Template.GetElementsByTagName("text")
$TextNodes.Item(0).AppendChild($Template.CreateTextNode("Scoop Install")) | Out-Null
$TextNodes.Item(1).AppendChild($Template.CreateTextNode("Scoop has been installed succesfully!")) | Out-Null
$Toast = [Windows.UI.Notifications.ToastNotification]::new($Template)
$Notifier = [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier("Windows Sandbox")
$Notifier.Show($Toast)
