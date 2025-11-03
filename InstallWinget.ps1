Install-PackageProvider -Name NuGet -Force | Out-Null
Install-Module -Name Microsoft.WinGet.Client -Force -Repository PSGallery | Out-Null
Repair-WinGetPackageManager -AllUsers

[Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
$Template = [Windows.UI.Notifications.ToastNotificationManager]::GetTemplateContent([Windows.UI.Notifications.ToastTemplateType]::ToastText02)
$TextNodes = $Template.GetElementsByTagName("text")
$TextNodes.Item(0).AppendChild($Template.CreateTextNode("Winget Install")) | Out-Null
$TextNodes.Item(1).AppendChild($Template.CreateTextNode("Winget has been installed succesfully!")) | Out-Null
$Toast = [Windows.UI.Notifications.ToastNotification]::new($Template)
$Notifier = [Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier("Windows Sandbox")
$Notifier.Show($Toast)
