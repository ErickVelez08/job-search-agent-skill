# Job Search Agent Skill - Corporate Setup Wizard (Windows WPF)
# 100% local, offline, plain-text auditable script. Never collects credentials or personal data.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms

$RepoRoot = Split-Path -Parent $PSScriptRoot
$DocsDir  = [Environment]::GetFolderPath('MyDocuments')

$Strings = @{
    en = @{
        WindowTitle       = 'Job Search Agent Skill - Setup Wizard (v1.0.0)'
        HeaderTitle       = 'Job Search Agent Skill'
        HeaderSubtitle    = 'Safe, structured AI job search setup - 100% local & zero credentials'
        LangLabel         = 'Language:'
        Step1Title        = '1. Private Workspace Folder (outside Git)'
        Step1Hint         = 'Your tracker, resume copies, and templates will be placed here.'
        BrowseBtn         = 'Browse...'
        Step2Title        = '2. Your Current Resume / CV (Optional)'
        Step2Hint         = 'PDF, Word (.docx), or LaTeX (.tex). Copied safely; your original is never modified.'
        CvPlaceholder     = 'No file selected (you can add it later)'
        PickCvBtn         = 'Select CV...'
        Step3Title        = '3. Also Install Skill Globally (Optional)'
        AntigravityChk    = 'Google Antigravity (%USERPROFILE%\.gemini\config\skills)'
        ClaudeChk         = 'Claude Code (%USERPROFILE%\.claude\skills)'
        PrivacyBanner     = 'Privacy guarantee: 100% offline. Never asks for passwords, IDs, or bank details.'
        InstallBtn        = 'Create Workspace & Install'
        ResultTitle       = 'Next Step - Paste This Prompt in Your AI Agent'
        CopyBtn           = 'Copy Prompt'
        CopiedBtn         = 'Copied!'
        OpenFolderBtn     = 'Open Workspace Folder'
        CloseBtn          = 'Close'
        DefaultFolderName = 'Job-Search'
        StatusReady       = 'Ready. Review options above and click "Create Workspace & Install".'
        StatusDone        = 'Workspace ready! Open this folder in Antigravity or Claude Code and paste the prompt below.'
        PromptWithCv      = 'Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker. My resume file is {0}.'
        PromptNoCv        = 'Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker.'
        DialogFolder      = 'Choose your private job-search workspace folder'
        DialogCv          = 'Select your current Resume / CV'
        ErrorTitle        = 'Setup Error'
        FolderRequired    = 'Please select a valid workspace folder.'
        TrackerKept       = 'Existing tracker preserved (not overwritten).'
    }
    es = @{
        WindowTitle       = 'Job Search Agent Skill - Asistente de Instalación (v1.0.0)'
        HeaderTitle       = 'Asistente de Búsqueda de Empleo con IA'
        HeaderSubtitle    = 'Configuración segura y estructurada - 100% local y sin contraseñas'
        LangLabel         = 'Idioma:'
        Step1Title        = '1. Carpeta Privada de Trabajo (fuera de Git)'
        Step1Hint         = 'Aquí se guardarán tu tracker, copia de tu CV y las plantillas.'
        BrowseBtn         = 'Elegir...'
        Step2Title        = '2. Tu CV Actual (Opcional)'
        Step2Hint         = 'PDF, Word (.docx) o LaTeX (.tex). Se copia de forma segura sin tocar tu original.'
        CvPlaceholder     = 'Ningún archivo seleccionado (puedes agregarlo luego)'
        PickCvBtn         = 'Elegir CV...'
        Step3Title        = '3. Instalar Skill Globalmente También (Opcional)'
        AntigravityChk    = 'Google Antigravity (%USERPROFILE%\.gemini\config\skills)'
        ClaudeChk         = 'Claude Code (%USERPROFILE%\.claude\skills)'
        PrivacyBanner     = 'Garantía de privacidad: 100% offline. Nunca pide claves, cédula ni datos bancarios.'
        InstallBtn        = 'Crear Carpeta e Instalar'
        ResultTitle       = 'Siguiente Paso - Pega Este Prompt en Tu Agente de IA'
        CopyBtn           = 'Copiar Prompt'
        CopiedBtn         = '¡Copiado!'
        OpenFolderBtn     = 'Abrir Carpeta'
        CloseBtn          = 'Cerrar'
        DefaultFolderName = 'Busqueda-Empleo'
        StatusReady       = 'Listo. Revisa las opciones y haz clic en "Crear Carpeta e Instalar".'
        StatusDone        = '¡Carpeta lista! Abre esta carpeta en Antigravity o Claude Code y pega el prompt de abajo.'
        PromptWithCv      = 'Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker. Mi CV es el archivo {0}.'
        PromptNoCv        = 'Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker.'
        DialogFolder      = 'Elige tu carpeta privada de búsqueda de empleo'
        DialogCv          = 'Selecciona tu CV actual'
        ErrorTitle        = 'Error de Instalación'
        FolderRequired    = 'Por favor selecciona una carpeta de trabajo válida.'
        TrackerKept       = 'Se conservó tu tracker existente (no se sobrescribió).'
    }
}

$InitialLang = if ([System.Globalization.CultureInfo]::CurrentUICulture.TwoLetterISOLanguageName -eq 'es') { 'es' } else { 'en' }
$Script:CurrentLang = $InitialLang
$Script:SelectedCvPath = ''
$Script:UserEditedFolder = $false
$Script:LastWorkspace = ''

[xml]$Xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Job Search Agent Skill - Setup Wizard"
        Height="680" Width="700" MinHeight="640" MinWidth="640"
        WindowStartupLocation="CenterScreen"
        Background="#F8FAFC" FontFamily="Segoe UI">
    <Window.Resources>
        <Style x:Key="CardBorder" TargetType="Border">
            <Setter Property="Background" Value="#FFFFFF"/>
            <Setter Property="BorderBrush" Value="#E2E8F0"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="CornerRadius" Value="8"/>
            <Setter Property="Padding" Value="14"/>
            <Setter Property="Margin" Value="0,0,0,10"/>
        </Style>
        <Style x:Key="PrimaryBtn" TargetType="Button">
            <Setter Property="Background" Value="#1D4ED8"/>
            <Setter Property="Foreground" Value="#FFFFFF"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="Padding" Value="18,9"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Cursor" Value="Hand"/>
        </Style>
        <Style x:Key="SecondaryBtn" TargetType="Button">
            <Setter Property="Background" Value="#FFFFFF"/>
            <Setter Property="Foreground" Value="#1E293B"/>
            <Setter Property="FontWeight" Value="Medium"/>
            <Setter Property="FontSize" Value="12"/>
            <Setter Property="Padding" Value="12,7"/>
            <Setter Property="BorderBrush" Value="#CBD5E1"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Cursor" Value="Hand"/>
        </Style>
    </Window.Resources>

    <Grid>
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>

        <!-- Corporate Navy Header -->
        <Border Grid.Row="0" Background="#0F172A" Padding="22,16">
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>
                <StackPanel Grid.Column="0">
                    <TextBlock x:Name="TxtHeaderTitle" Text="Job Search Agent Skill" Foreground="#FFFFFF" FontSize="20" FontWeight="Bold"/>
                    <TextBlock x:Name="TxtHeaderSubtitle" Text="Safe, structured AI job search setup" Foreground="#94A3B8" FontSize="12" Margin="0,3,0,0"/>
                </StackPanel>
                <StackPanel Grid.Column="1" Orientation="Horizontal" VerticalAlignment="Center">
                    <TextBlock x:Name="TxtLangLabel" Text="Language:" Foreground="#CBD5E1" FontSize="12" VerticalAlignment="Center" Margin="0,0,8,0"/>
                    <ComboBox x:Name="CmbLang" Width="110" Height="28" VerticalContentAlignment="Center" FontSize="12">
                        <ComboBoxItem Content="English" Tag="en"/>
                        <ComboBoxItem Content="Español" Tag="es"/>
                    </ComboBox>
                </StackPanel>
            </Grid>
        </Border>

        <!-- Main Body -->
        <ScrollViewer Grid.Row="1" VerticalScrollBarVisibility="Auto" Padding="22,14,22,10">
            <StackPanel>
                <!-- Step 1: Workspace Folder -->
                <Border Style="{StaticResource CardBorder}">
                    <StackPanel>
                        <TextBlock x:Name="TxtStep1Title" FontSize="13.5" FontWeight="SemiBold" Foreground="#0F172A"/>
                        <TextBlock x:Name="TxtStep1Hint" FontSize="11.5" Foreground="#64748B" Margin="0,2,0,8"/>
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="Auto"/>
                            </Grid.ColumnDefinitions>
                            <TextBox x:Name="TxtFolderPath" Grid.Column="0" Height="32" VerticalContentAlignment="Center" Padding="8,0" BorderBrush="#CBD5E1" FontSize="12"/>
                            <Button x:Name="BtnBrowseFolder" Grid.Column="1" Style="{StaticResource SecondaryBtn}" Margin="8,0,0,0" Height="32"/>
                        </Grid>
                    </StackPanel>
                </Border>

                <!-- Step 2: Current CV -->
                <Border Style="{StaticResource CardBorder}">
                    <StackPanel>
                        <TextBlock x:Name="TxtStep2Title" FontSize="13.5" FontWeight="SemiBold" Foreground="#0F172A"/>
                        <TextBlock x:Name="TxtStep2Hint" FontSize="11.5" Foreground="#64748B" Margin="0,2,0,8"/>
                        <Grid>
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="Auto"/>
                            </Grid.ColumnDefinitions>
                            <TextBox x:Name="TxtCvPath" Grid.Column="0" Height="32" VerticalContentAlignment="Center" Padding="8,0" BorderBrush="#CBD5E1" Background="#F8FAFC" Foreground="#475569" IsReadOnly="True" FontSize="12"/>
                            <Button x:Name="BtnPickCv" Grid.Column="1" Style="{StaticResource SecondaryBtn}" Margin="8,0,0,0" Height="32"/>
                        </Grid>
                    </StackPanel>
                </Border>

                <!-- Step 3: Global Agent Install -->
                <Border Style="{StaticResource CardBorder}">
                    <StackPanel>
                        <TextBlock x:Name="TxtStep3Title" FontSize="13.5" FontWeight="SemiBold" Foreground="#0F172A" Margin="0,0,0,8"/>
                        <CheckBox x:Name="ChkAntigravity" IsChecked="True" FontSize="12" Foreground="#1E293B" Margin="0,0,0,6"/>
                        <CheckBox x:Name="ChkClaude" IsChecked="True" FontSize="12" Foreground="#1E293B"/>
                    </StackPanel>
                </Border>

                <!-- Privacy Banner -->
                <Border Background="#EFF6FF" BorderBrush="#BFDBFE" BorderThickness="1" CornerRadius="6" Padding="12,8" Margin="0,0,0,10">
                    <TextBlock x:Name="TxtPrivacyBanner" FontSize="11.5" Foreground="#1E40AF" TextWrapping="Wrap"/>
                </Border>

                <!-- Result & Starter Prompt Panel -->
                <Border x:Name="PanelResult" Style="{StaticResource CardBorder}" Visibility="Collapsed" Background="#F0FDF4" BorderBrush="#86EFAC">
                    <StackPanel>
                        <TextBlock x:Name="TxtResultTitle" FontSize="13" FontWeight="SemiBold" Foreground="#166534" Margin="0,0,0,6"/>
                        <TextBlock x:Name="TxtInstallSummary" FontSize="11.5" Foreground="#15803D" TextWrapping="Wrap" Margin="0,0,0,8"/>
                        <TextBox x:Name="TxtStarterPrompt" Height="68" TextWrapping="Wrap" IsReadOnly="True" Padding="8" Background="#FFFFFF" BorderBrush="#BBF7D0" FontFamily="Consolas" FontSize="11.5"/>
                        <StackPanel Orientation="Horizontal" Margin="0,8,0,0">
                            <Button x:Name="BtnCopyPrompt" Style="{StaticResource PrimaryBtn}" Background="#15803D" Padding="14,7" FontSize="12"/>
                            <Button x:Name="BtnOpenFolder" Style="{StaticResource SecondaryBtn}" Margin="8,0,0,0"/>
                        </StackPanel>
                    </StackPanel>
                </Border>
            </StackPanel>
        </ScrollViewer>

        <!-- Footer Action Bar -->
        <Border Grid.Row="2" Background="#FFFFFF" BorderBrush="#E2E8F0" BorderThickness="0,1,0,0" Padding="22,12">
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>
                <TextBlock x:Name="TxtStatus" Grid.Column="0" FontSize="11.5" Foreground="#475569" VerticalAlignment="Center" TextWrapping="Wrap" Margin="0,0,12,0"/>
                <StackPanel Grid.Column="1" Orientation="Horizontal">
                    <Button x:Name="BtnClose" Style="{StaticResource SecondaryBtn}" Margin="0,0,8,0"/>
                    <Button x:Name="BtnInstall" Style="{StaticResource PrimaryBtn}"/>
                </StackPanel>
            </Grid>
        </Border>
    </Grid>
</Window>
'@

$Reader = New-Object System.Xml.XmlNodeReader $Xaml
$Window = [Windows.Markup.XamlReader]::Load($Reader)

$TxtHeaderTitle    = $Window.FindName('TxtHeaderTitle')
$TxtHeaderSubtitle = $Window.FindName('TxtHeaderSubtitle')
$TxtLangLabel      = $Window.FindName('TxtLangLabel')
$CmbLang           = $Window.FindName('CmbLang')
$TxtStep1Title     = $Window.FindName('TxtStep1Title')
$TxtStep1Hint      = $Window.FindName('TxtStep1Hint')
$TxtFolderPath     = $Window.FindName('TxtFolderPath')
$BtnBrowseFolder   = $Window.FindName('BtnBrowseFolder')
$TxtStep2Title     = $Window.FindName('TxtStep2Title')
$TxtStep2Hint      = $Window.FindName('TxtStep2Hint')
$TxtCvPath         = $Window.FindName('TxtCvPath')
$BtnPickCv         = $Window.FindName('BtnPickCv')
$TxtStep3Title     = $Window.FindName('TxtStep3Title')
$ChkAntigravity    = $Window.FindName('ChkAntigravity')
$ChkClaude         = $Window.FindName('ChkClaude')
$TxtPrivacyBanner  = $Window.FindName('TxtPrivacyBanner')
$PanelResult       = $Window.FindName('PanelResult')
$TxtResultTitle    = $Window.FindName('TxtResultTitle')
$TxtInstallSummary = $Window.FindName('TxtInstallSummary')
$TxtStarterPrompt  = $Window.FindName('TxtStarterPrompt')
$BtnCopyPrompt     = $Window.FindName('BtnCopyPrompt')
$BtnOpenFolder     = $Window.FindName('BtnOpenFolder')
$TxtStatus         = $Window.FindName('TxtStatus')
$BtnClose          = $Window.FindName('BtnClose')
$BtnInstall        = $Window.FindName('BtnInstall')

function Update-UiLanguage {
    param([string]$Lang)
    $Script:CurrentLang = $Lang
    $s = $Strings[$Lang]
    $Window.Title           = $s.WindowTitle
    $TxtHeaderTitle.Text    = $s.HeaderTitle
    $TxtHeaderSubtitle.Text = $s.HeaderSubtitle
    $TxtLangLabel.Text      = $s.LangLabel
    $TxtStep1Title.Text     = $s.Step1Title
    $TxtStep1Hint.Text      = $s.Step1Hint
    $BtnBrowseFolder.Content = $s.BrowseBtn
    $TxtStep2Title.Text     = $s.Step2Title
    $TxtStep2Hint.Text      = $s.Step2Hint
    $BtnPickCv.Content      = $s.PickCvBtn
    $TxtStep3Title.Text     = $s.Step3Title
    $ChkAntigravity.Content = $s.AntigravityChk
    $ChkClaude.Content      = $s.ClaudeChk
    $TxtPrivacyBanner.Text  = $s.PrivacyBanner
    $BtnInstall.Content     = $s.InstallBtn
    $TxtResultTitle.Text    = $s.ResultTitle
    $BtnCopyPrompt.Content  = $s.CopyBtn
    $BtnOpenFolder.Content  = $s.OpenFolderBtn
    $BtnClose.Content       = $s.CloseBtn

    if (-not $Script:UserEditedFolder) {
        $TxtFolderPath.Text = Join-Path $DocsDir $s.DefaultFolderName
    }
    if ([string]::IsNullOrWhiteSpace($Script:SelectedCvPath)) {
        $TxtCvPath.Text = $s.CvPlaceholder
    }
    if ($PanelResult.Visibility -ne 'Visible') {
        $TxtStatus.Text = $s.StatusReady
    }
}

$CmbLang.SelectedIndex = if ($InitialLang -eq 'es') { 1 } else { 0 }
Update-UiLanguage -Lang $InitialLang

$CmbLang.Add_SelectionChanged({
    if ($CmbLang.SelectedItem) {
        $tag = [string]$CmbLang.SelectedItem.Tag
        if ($tag) { Update-UiLanguage -Lang $tag }
    }
})

$TxtFolderPath.Add_TextChanged({
    $enDef = Join-Path $DocsDir $Strings['en'].DefaultFolderName
    $esDef = Join-Path $DocsDir $Strings['es'].DefaultFolderName
    if ($TxtFolderPath.Text -ne $enDef -and $TxtFolderPath.Text -ne $esDef) {
        $Script:UserEditedFolder = $true
    }
})

$BtnBrowseFolder.Add_Click({
    $s = $Strings[$Script:CurrentLang]
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = $s.DialogFolder
    $dlg.SelectedPath = if (Test-Path $TxtFolderPath.Text) { $TxtFolderPath.Text } else { $DocsDir }
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $Script:UserEditedFolder = $true
        $TxtFolderPath.Text = $dlg.SelectedPath
    }
})

$BtnPickCv.Add_Click({
    $s = $Strings[$Script:CurrentLang]
    $dlg = New-Object System.Windows.Forms.OpenFileDialog
    $dlg.Title  = $s.DialogCv
    $dlg.Filter = 'Resumes (*.pdf;*.docx;*.doc;*.tex)|*.pdf;*.docx;*.doc;*.tex|All files (*.*)|*.*'
    if ($dlg.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $Script:SelectedCvPath = $dlg.FileName
        $TxtCvPath.Text = $dlg.FileName
        $TxtCvPath.Foreground = '#0F172A'
    }
})

$BtnInstall.Add_Click({
    $s = $Strings[$Script:CurrentLang]
    $targetDir = $TxtFolderPath.Text.Trim()
    if ([string]::IsNullOrWhiteSpace($targetDir)) {
        [System.Windows.MessageBox]::Show($s.FolderRequired, $s.ErrorTitle, 'OK', 'Warning') | Out-Null
        return
    }

    try {
        $lang = $Script:CurrentLang
        $skillName   = if ($lang -eq 'es') { 'postular-empleos' } else { 'job-search-assistant' }
        $trackerSrc  = if ($lang -eq 'es') { Join-Path $RepoRoot 'templates\es\tracker_postulaciones.template.md' } else { Join-Path $RepoRoot 'templates\en\job_tracker.template.md' }
        $trackerDst  = if ($lang -eq 'es') { Join-Path $targetDir 'tracker_postulaciones.md' } else { Join-Path $targetDir 'job_tracker.md' }
        $latexSrc    = if ($lang -eq 'es') { Join-Path $RepoRoot 'templates\es\cv_base_ats.tex' } else { Join-Path $RepoRoot 'templates\en\cv_base_ats.tex' }
        $skillSrcDir = Join-Path $RepoRoot "skills\$skillName"

        New-Item -ItemType Directory -Force -Path $targetDir | Out-Null

        # 1. Copy skill folder into private workspace (fallback if agent doesn't auto-discover global skills)
        $localSkillDir = Join-Path $targetDir $skillName
        New-Item -ItemType Directory -Force -Path $localSkillDir | Out-Null
        Copy-Item -Force -Recurse (Join-Path $skillSrcDir '*') $localSkillDir

        # 2. Copy tracker template without overwriting existing user tracker
        $summaryLines = New-Object System.Collections.Generic.List[string]
        $summaryLines.Add("✓ Workspace: $targetDir")
        if (-not (Test-Path $trackerDst)) {
            Copy-Item -Force $trackerSrc $trackerDst
            $summaryLines.Add("✓ Tracker created: $(Split-Path -Leaf $trackerDst)")
        } else {
            $summaryLines.Add("• $($s.TrackerKept)")
        }

        # 3. Copy optional ATS LaTeX template
        if (Test-Path $latexSrc) {
            $tplDir = Join-Path $targetDir 'templates'
            New-Item -ItemType Directory -Force -Path $tplDir | Out-Null
            Copy-Item -Force $latexSrc (Join-Path $tplDir 'cv_base_ats.tex')
        }

        # 4. Copy user's existing CV if selected
        $copiedCvName = ''
        if (-not [string]::IsNullOrWhiteSpace($Script:SelectedCvPath) -and (Test-Path $Script:SelectedCvPath)) {
            $copiedCvName = Split-Path -Leaf $Script:SelectedCvPath
            $cvDst = Join-Path $targetDir $copiedCvName
            if ($Script:SelectedCvPath -ne $cvDst) {
                Copy-Item -Force $Script:SelectedCvPath $cvDst
            }
            $summaryLines.Add("✓ CV copied: $copiedCvName")
        }

        # 5. Optional global installs (Antigravity & Claude Code)
        if ($ChkAntigravity.IsChecked) {
            $agyDest = Join-Path $env:USERPROFILE ".gemini\config\skills\$skillName"
            New-Item -ItemType Directory -Force -Path $agyDest | Out-Null
            Copy-Item -Force -Recurse (Join-Path $skillSrcDir '*') $agyDest
            $summaryLines.Add("✓ Installed globally for Antigravity")
        }
        if ($ChkClaude.IsChecked) {
            $claudeDest = Join-Path $env:USERPROFILE ".claude\skills\$skillName"
            New-Item -ItemType Directory -Force -Path $claudeDest | Out-Null
            Copy-Item -Force -Recurse (Join-Path $skillSrcDir '*') $claudeDest
            $summaryLines.Add("✓ Installed globally for Claude Code")
        }

        $promptText = if ($copiedCvName) { [string]::Format($s.PromptWithCv, $copiedCvName) } else { $s.PromptNoCv }
        $TxtInstallSummary.Text = ($summaryLines -join "`r`n")
        $TxtStarterPrompt.Text  = $promptText
        $BtnCopyPrompt.Content  = $s.CopyBtn
        $PanelResult.Visibility = 'Visible'
        $TxtStatus.Text         = $s.StatusDone
        $Script:LastWorkspace   = $targetDir
    }
    catch {
        [System.Windows.MessageBox]::Show($_.Exception.Message, $s.ErrorTitle, 'OK', 'Error') | Out-Null
    }
})

$BtnCopyPrompt.Add_Click({
    $s = $Strings[$Script:CurrentLang]
    if (-not [string]::IsNullOrWhiteSpace($TxtStarterPrompt.Text)) {
        [System.Windows.Clipboard]::SetText($TxtStarterPrompt.Text)
        $BtnCopyPrompt.Content = $s.CopiedBtn
    }
})

$BtnOpenFolder.Add_Click({
    if ($Script:LastWorkspace -and (Test-Path $Script:LastWorkspace)) {
        Start-Process explorer.exe $Script:LastWorkspace
    }
})

$BtnClose.Add_Click({ $Window.Close() })

$Window.ShowDialog() | Out-Null
