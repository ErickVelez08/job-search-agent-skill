#Requires -Version 5.1
# Visual Windows Setup Wizard for Job Search Agent Skill (EN / ES)
# 100% local, offline, zero credentials. Never overwrites existing tracker or resumes.

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms

$RepoRoot = Split-Path -Parent $PSScriptRoot
$DocsDir  = [Environment]::GetFolderPath('MyDocuments')

$Strings = @{
    en = @{
        WindowTitle       = 'Job Search Agent Skill - Setup Wizard (v1.2.1)'
        HeaderTitle       = 'Job Search Agent Skill'
        HeaderSubtitle    = 'Safe, structured AI job search setup  ·  100% local & zero credentials'
        BadgeVersion      = 'v1.2.1'
        Step1Title        = 'Private Workspace Folder'
        Step1Hint         = 'Your tracker, tailored resumes (cvs/), and templates live here — always outside Git.'
        BrowseBtn         = 'Browse...'
        Step2Title        = 'Current Resume / CV (Optional)'
        Step2Hint         = 'PDF, Word (.docx), or LaTeX (.tex). Copied safely; your original file is never touched.'
        CvPlaceholder     = 'No file selected (you can add your resume later)'
        PickCvBtn         = 'Select CV...'
        Step3Title        = 'AI Agent Integration'
        Step3HintNew      = 'Detected AI agents on this PC are pre-selected. Uncheck any you do not want.'
        Step3HintAlready  = 'Skill already installed on your detected agent(s). Enable "Update SKILL.md" only to upgrade with a .bak backup.'
        Step3HintNone     = 'No AI agent folder detected yet. Select where you plan to use the skill (optional — it is always installed in your workspace).'
        BadgeInstalled    = 'Installed'
        BadgeDetected     = 'Detected'
        BadgeNotFound     = 'Not found'
        AntigravityChk    = 'Google Antigravity'
        AntigravityPath   = '%USERPROFILE%\.gemini\config\skills'
        ClaudeChk         = 'Claude Code'
        ClaudePath        = '%USERPROFILE%\.claude\skills'
        UpdateSkillChk    = 'Update existing SKILL.md to v1.2.1 (backs up previous copy as .bak; never touches tracker or CVs)'
        PrivacyBanner     = '100% offline & local. Never asks for passwords, 2FA codes, national IDs, or bank details.'
        InstallBtn        = 'Create Workspace & Install'
        InstallOnlyBtn    = 'Install'
        UpdateBtn         = 'Update Skill'
        ResultTitle       = 'Workspace Ready — Paste This Prompt in Your AI Agent'
        CopyBtn           = 'Copy Prompt'
        CopiedBtn         = 'Copied!'
        OpenFolderBtn     = 'Open Folder'
        CloseBtn          = 'Close'
        DefaultFolderName = 'Job-Search'
        StatusReady       = 'Ready to set up your private job-search workspace.'
        StatusDone        = 'Done! Open the workspace folder in Antigravity or Claude Code and paste the prompt.'
        PromptWithCv      = 'Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker. My resume file is {0}.'
        PromptNoCv        = 'Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and guide me through the initial onboarding (Section 0A) to set up my profile, commute zones, salary rules, and tracker.'
        PromptExisting    = 'Use the job-search-assistant skill (if you cannot find it, read job-search-assistant/SKILL.md in this folder and follow it) and run a complete round following Section 0B (if my tracker still has PENDING fields, first guide me through the initial onboarding in Section 0A). Do not apply to roles I have not selected or send any message without my approval of the draft.'
        DialogFolder      = 'Choose your private job-search workspace folder'
        DialogCv          = 'Select your current Resume / CV'
        ErrorTitle        = 'Setup Error'
        FolderRequired    = 'Please select a valid workspace folder.'
        TrackerKept       = 'Existing tracker preserved (not overwritten).'
        FolderNotRooted   = 'Please enter a full folder path (for example C:\Users\you\Documents\Job-Search).'
        FolderIsFile      = 'That path is a file, not a folder.'
        FolderInvalid     = 'That folder path contains characters Windows does not allow (such as : " < > | ? * in a folder name).'
        FolderInRepo      = 'Do not use a folder inside this downloaded repository: your private data could end up on GitHub. Choose a folder in Documents instead.'
        FolderSystem      = 'Do not use a protected Windows system folder (Windows or Program Files): the agent would keep asking for permission. Choose a folder inside Documents instead.'
        SumWorkspace      = 'Workspace: {0}'
        SumTracker        = 'Tracker created: {0}'
        SumCv             = 'Resume copied (your original was not modified): {0}'
        SumCvSame         = 'Your resume is already in the folder: {0}'
        SumSkill          = 'Skill installed: {0}'
        SumSkillUpdated   = 'Skill updated (previous copy backed up as {1}): {0}'
        SumSkillKept      = 'Already installed (preserved): {0}'
        SumSkillCurrent   = 'Already up to date (no changes): {0}'
    }
    es = @{
        WindowTitle       = 'Job Search Agent Skill - Asistente de Instalación (v1.2.1)'
        HeaderTitle       = 'Asistente de Búsqueda de Empleo'
        HeaderSubtitle    = 'Configuración segura y estructurada con IA  ·  100% local y sin contraseñas'
        BadgeVersion      = 'v1.2.1'
        Step1Title        = 'Carpeta Privada de Trabajo'
        Step1Hint         = 'Aquí se guardan tu tracker, tus CVs adaptados (cvs/) y plantillas — siempre fuera de Git.'
        BrowseBtn         = 'Examinar...'
        Step2Title        = 'Tu CV Actual (Opcional)'
        Step2Hint         = 'PDF, Word (.docx) o LaTeX (.tex). Se copia de forma segura; tu original jamás se modifica.'
        CvPlaceholder     = 'Ningún archivo seleccionado (puedes agregarlo después)'
        PickCvBtn         = 'Elegir CV...'
        Step3Title        = 'Integración con Agentes de IA'
        Step3HintNew      = 'Preseleccionamos los agentes de IA detectados en este equipo. Puedes marcar o desmarcar cualquiera.'
        Step3HintAlready  = 'El skill ya está instalado en tus agentes detectados. Marca "Actualizar SKILL.md" solo para actualizarlo (con respaldo .bak).'
        Step3HintNone     = 'Aún no se detectaron carpetas de agentes de IA. Elige en cuál planeas usarlo (opcional — siempre se instala en tu carpeta).'
        BadgeInstalled    = 'Instalado'
        BadgeDetected     = 'Detectado'
        BadgeNotFound     = 'No detectado'
        AntigravityChk    = 'Google Antigravity'
        AntigravityPath   = '%USERPROFILE%\.gemini\config\skills'
        ClaudeChk         = 'Claude Code'
        ClaudePath        = '%USERPROFILE%\.claude\skills'
        UpdateSkillChk    = 'Actualizar SKILL.md existente a v1.2.1 (respalda la copia anterior como .bak; nunca toca tu tracker ni CVs)'
        PrivacyBanner     = '100% local y sin conexión. Nunca pide contraseñas, códigos 2FA, cédula ni datos bancarios.'
        InstallBtn        = 'Crear Carpeta e Instalar'
        InstallOnlyBtn    = 'Instalar'
        UpdateBtn         = 'Actualizar Skill'
        ResultTitle       = 'Todo Listo — Pega Este Prompt en Tu Agente de IA'
        CopyBtn           = 'Copiar Prompt'
        CopiedBtn         = '¡Copiado!'
        OpenFolderBtn     = 'Abrir Carpeta'
        CloseBtn          = 'Cerrar'
        DefaultFolderName = 'Busqueda-Empleo'
        StatusReady       = 'Listo para crear tu carpeta privada de búsqueda de empleo.'
        StatusDone        = '¡Listo! Abre esta carpeta en Antigravity o Claude Code y pega el prompt.'
        PromptWithCv      = 'Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker. Mi CV es el archivo {0}.'
        PromptNoCv        = 'Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y guíame en la configuración inicial (sección 0A) para armar mi perfil, zonas de movilidad, reglas salariales y tracker.'
        PromptExisting    = 'Usa el skill postular-empleos (si no lo encuentras, lee postular-empleos/SKILL.md en esta carpeta y síguelo) y ejecuta una ronda completa siguiendo la sección 0B (si mi tracker aún tiene campos PENDIENTE, primero guíame en la configuración inicial de la sección 0A). No postules a vacantes que yo no elija ni envíes mensajes sin aprobar el borrador.'
        DialogFolder      = 'Elige tu carpeta privada de búsqueda de empleo'
        DialogCv          = 'Selecciona tu CV actual'
        ErrorTitle        = 'Error de Instalación'
        FolderRequired    = 'Por favor selecciona una carpeta de trabajo válida.'
        TrackerKept       = 'Se conservó tu tracker existente (no se sobrescribió).'
        FolderNotRooted   = 'Escribe la ruta completa de la carpeta (por ejemplo C:\Users\tu-usuario\Documents\Busqueda-Empleo).'
        FolderIsFile      = 'Esa ruta es un archivo, no una carpeta.'
        FolderInvalid     = 'La ruta contiene caracteres que Windows no permite (como : " < > | ? * en el nombre de una carpeta).'
        FolderInRepo      = 'No uses una carpeta dentro de este repositorio descargado: tus datos privados podrían terminar en GitHub. Elige una carpeta en Documentos.'
        FolderSystem      = 'No uses una carpeta protegida del sistema (Windows o Archivos de programa): el agente te pediría permisos a cada rato. Elige una carpeta dentro de Documentos.'
        SumWorkspace      = 'Carpeta: {0}'
        SumTracker        = 'Tracker creado: {0}'
        SumCv             = 'CV copiado (tu original no se modificó): {0}'
        SumCvSame         = 'Tu CV ya está en la carpeta: {0}'
        SumSkill          = 'Skill instalado: {0}'
        SumSkillUpdated   = 'Skill actualizado (copia anterior guardada como {1}): {0}'
        SumSkillKept      = 'Ya instalado (conservado): {0}'
        SumSkillCurrent   = 'Ya está al día (sin cambios): {0}'
    }
}

$InitialLang = if ([System.Globalization.CultureInfo]::CurrentUICulture.TwoLetterISOLanguageName -eq 'es') { 'es' } else { 'en' }
$Script:CurrentLang = $InitialLang
$Script:SelectedCvPath = ''
$Script:UserEditedFolder = $false
$Script:LastWorkspace = ''
$Script:AgyHasSkill = $false
$Script:ClaudeHasSkill = $false

# True when every file of the source skill folder exists in Destination with identical content.
function Test-SkillFolderCurrent {
    param([string]$Source, [string]$Destination)
    $srcRoot = (Resolve-Path -LiteralPath $Source).Path.TrimEnd('\', '/')
    foreach ($file in Get-ChildItem -LiteralPath $srcRoot -Recurse -File -Force) {
        $rel = $file.FullName.Substring($srcRoot.Length).TrimStart('\', '/')
        $dst = Join-Path $Destination $rel
        if (-not (Test-Path -LiteralPath $dst -PathType Leaf)) { return $false }
        if ((Get-FileHash -LiteralPath $file.FullName).Hash -ne (Get-FileHash -LiteralPath $dst).Hash) { return $false }
    }
    return $true
}

# Copies the skill folder. If SKILL.md already exists, preserves it unless -AllowUpdate is true (backing it up first).
function Install-SkillFolder {
    param([string]$Source, [string]$Destination, [bool]$AllowUpdate = $false)
    $dstSkill = Join-Path $Destination 'SKILL.md'
    if (Test-Path -LiteralPath $dstSkill -PathType Leaf) {
        if (-not $AllowUpdate) { return @{ Status = 'kept'; Backup = '' } }
        # Already identical to this version: change nothing and add no backup.
        if (Test-SkillFolderCurrent -Source $Source -Destination $Destination) { return @{ Status = 'current'; Backup = '' } }
        # One backup per skill folder: SKILL.md.bak always holds the version replaced last.
        $backupPath = Join-Path $Destination 'SKILL.md.bak'
        Copy-Item -LiteralPath $dstSkill -Destination $backupPath -Force
        Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
            Copy-Item -LiteralPath $_.FullName -Destination $Destination -Recurse -Force
        }
        return @{ Status = 'updated'; Backup = (Split-Path -Leaf $backupPath) }
    }
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
    Get-ChildItem -LiteralPath $Source -Force | ForEach-Object {
        Copy-Item -LiteralPath $_.FullName -Destination $Destination -Recurse -Force
    }
    return @{ Status = 'installed'; Backup = '' }
}

# Returns a path that does not exist yet: "name (2).ext", "name (3).ext"...
function Get-UniquePath {
    param([string]$Directory, [string]$FileName)
    $candidate = Join-Path $Directory $FileName
    $base = [IO.Path]::GetFileNameWithoutExtension($FileName)
    $ext  = [IO.Path]::GetExtension($FileName)
    $n = 2
    while (Test-Path -LiteralPath $candidate) {
        $candidate = Join-Path $Directory ('{0} ({1}){2}' -f $base, $n, $ext)
        $n++
    }
    return $candidate
}

# Validates the workspace folder. Returns the full path, or throws a localized message.
function Resolve-Workspace {
    param([string]$Path, [hashtable]$Text)
    if ($Path -notmatch '^[A-Za-z]:\\' -and $Path -notmatch '^\\\\[^\\]+\\[^\\]+') { throw $Text.FolderNotRooted }
    try { $full = [IO.Path]::GetFullPath($Path).TrimEnd('\') } catch { throw $Text.FolderInvalid }
    if ($full.IndexOfAny([char[]]'<>|?*"') -ge 0) { throw $Text.FolderInvalid }
    if (Test-Path -LiteralPath $full -PathType Leaf) { throw $Text.FolderIsFile }
    $repo = [IO.Path]::GetFullPath($RepoRoot).TrimEnd('\')
    if (($full + '\').StartsWith($repo + '\', [StringComparison]::OrdinalIgnoreCase)) { throw $Text.FolderInRepo }
    foreach ($sysRoot in @($env:SystemRoot, $env:ProgramFiles, ${env:ProgramFiles(x86)})) {
        if (-not [string]::IsNullOrWhiteSpace($sysRoot)) {
            $sysFull = [IO.Path]::GetFullPath($sysRoot).TrimEnd('\')
            if (($full + '\').StartsWith($sysFull + '\', [StringComparison]::OrdinalIgnoreCase)) { throw $Text.FolderSystem }
        }
    }
    return $full
}

[xml]$Xaml = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation"
        xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
        Title="Job Search Agent Skill - Setup Wizard"
        Height="745" Width="750" MinHeight="520" MinWidth="670"
        WindowStartupLocation="CenterScreen"
        Background="#F1F5F9" FontFamily="Segoe UI"
        UseLayoutRounding="True" SnapsToDevicePixels="True"
        TextOptions.TextFormattingMode="Display">
    <Window.Resources>
        <!-- Soft Card Style -->
        <Style x:Key="CardBorder" TargetType="Border">
            <Setter Property="Background" Value="#FFFFFF"/>
            <Setter Property="BorderBrush" Value="#E2E8F0"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="CornerRadius" Value="12"/>
            <Setter Property="Padding" Value="16,12"/>
            <Setter Property="Margin" Value="0,0,0,10"/>
            <Setter Property="Effect">
                <Setter.Value>
                    <DropShadowEffect BlurRadius="14" ShadowDepth="2" Direction="270" Opacity="0.06" Color="#0F172A"/>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Step Number Pill -->
        <Style x:Key="StepBadge" TargetType="Border">
            <Setter Property="Width" Value="24"/>
            <Setter Property="Height" Value="24"/>
            <Setter Property="CornerRadius" Value="12"/>
            <Setter Property="Background" Value="#EEF2FF"/>
            <Setter Property="BorderBrush" Value="#C7D2FE"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Margin" Value="0,0,10,0"/>
            <Setter Property="VerticalAlignment" Value="Center"/>
        </Style>

        <!-- Modern Primary Button -->
        <Style x:Key="PrimaryBtn" TargetType="Button">
            <Setter Property="Background" Value="#2563EB"/>
            <Setter Property="Foreground" Value="#FFFFFF"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="FontSize" Value="13"/>
            <Setter Property="Padding" Value="20,10"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Grid>
                            <Border x:Name="ShadowBd" Background="{TemplateBinding Background}" CornerRadius="8">
                                <Border.Effect>
                                    <DropShadowEffect BlurRadius="8" ShadowDepth="2" Direction="270" Opacity="0.18" Color="#1D4ED8"/>
                                </Border.Effect>
                            </Border>
                            <Border x:Name="Bd" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                                <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                        </Grid>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#1D4ED8"/>
                                <Setter TargetName="ShadowBd" Property="Background" Value="#1D4ED8"/>
                            </Trigger>
                            <Trigger Property="IsPressed" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#1E40AF"/>
                                <Setter TargetName="ShadowBd" Property="Background" Value="#1E40AF"/>
                            </Trigger>
                            <Trigger Property="IsEnabled" Value="False">
                                <Setter TargetName="Bd" Property="Opacity" Value="0.5"/>
                                <Setter TargetName="ShadowBd" Property="Opacity" Value="0.5"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Modern Emerald Success Button -->
        <Style x:Key="SuccessBtn" TargetType="Button">
            <Setter Property="Background" Value="#059669"/>
            <Setter Property="Foreground" Value="#FFFFFF"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="FontSize" Value="12.5"/>
            <Setter Property="Padding" Value="16,8"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="BorderThickness" Value="0"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="Bd" Background="{TemplateBinding Background}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#047857"/>
                            </Trigger>
                            <Trigger Property="IsPressed" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#065F46"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Modern Secondary Button -->
        <Style x:Key="SecondaryBtn" TargetType="Button">
            <Setter Property="Background" Value="#FFFFFF"/>
            <Setter Property="Foreground" Value="#1E293B"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="FontSize" Value="12"/>
            <Setter Property="Padding" Value="14,8"/>
            <Setter Property="BorderBrush" Value="#CBD5E1"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="Button">
                        <Border x:Name="Bd" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="8" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#F8FAFC"/>
                                <Setter TargetName="Bd" Property="BorderBrush" Value="#94A3B8"/>
                            </Trigger>
                            <Trigger Property="IsPressed" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#E2E8F0"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Modern Rounded TextBox -->
        <Style x:Key="ModernTextBox" TargetType="TextBox">
            <Setter Property="Height" Value="36"/>
            <Setter Property="Padding" Value="10,0"/>
            <Setter Property="FontSize" Value="12.5"/>
            <Setter Property="Foreground" Value="#0F172A"/>
            <Setter Property="Background" Value="#F8FAFC"/>
            <Setter Property="BorderBrush" Value="#CBD5E1"/>
            <Setter Property="BorderThickness" Value="1"/>
            <Setter Property="VerticalContentAlignment" Value="Center"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="TextBox">
                        <Border x:Name="Bd" Background="{TemplateBinding Background}" BorderBrush="{TemplateBinding BorderBrush}" BorderThickness="{TemplateBinding BorderThickness}" CornerRadius="8">
                            <ScrollViewer x:Name="PART_ContentHost" VerticalAlignment="Center" Margin="2,0"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="Bd" Property="BorderBrush" Value="#94A3B8"/>
                            </Trigger>
                            <Trigger Property="IsKeyboardFocused" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#FFFFFF"/>
                                <Setter TargetName="Bd" Property="BorderBrush" Value="#2563EB"/>
                                <Setter TargetName="Bd" Property="BorderThickness" Value="1.5"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Modern CheckBox with Vector Checkmark -->
        <Style x:Key="ModernCheckBox" TargetType="CheckBox">
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Foreground" Value="#1E293B"/>
            <Setter Property="FontSize" Value="12.5"/>
            <Setter Property="HorizontalContentAlignment" Value="Stretch"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="CheckBox">
                        <Grid Background="Transparent">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="Auto"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>
                            <Border x:Name="Box" Grid.Column="0" Width="18" Height="18" CornerRadius="5" Background="#FFFFFF" BorderBrush="#94A3B8" BorderThickness="1.5" Margin="0,0,10,0" VerticalAlignment="Center">
                                <Path x:Name="CheckMark" Data="M 3,8.5 L 6.8,12 L 13.5,4.5" Stroke="#FFFFFF" StrokeThickness="2.1" StrokeStartLineCap="Round" StrokeEndLineCap="Round" StrokeLineJoin="Round" Visibility="Collapsed"/>
                            </Border>
                            <ContentPresenter Grid.Column="1" VerticalAlignment="Center" RecognizesAccessKey="True"/>
                        </Grid>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsChecked" Value="True">
                                <Setter TargetName="Box" Property="Background" Value="#2563EB"/>
                                <Setter TargetName="Box" Property="BorderBrush" Value="#2563EB"/>
                                <Setter TargetName="CheckMark" Property="Visibility" Value="Visible"/>
                            </Trigger>
                            <Trigger Property="IsMouseOver" Value="True">
                                <Setter TargetName="Box" Property="BorderBrush" Value="#2563EB"/>
                            </Trigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>

        <!-- Segmented Language Toggle RadioButton -->
        <Style x:Key="LangPill" TargetType="RadioButton">
            <Setter Property="Foreground" Value="#CBD5E1"/>
            <Setter Property="FontSize" Value="11.5"/>
            <Setter Property="FontWeight" Value="SemiBold"/>
            <Setter Property="Padding" Value="11,5"/>
            <Setter Property="Cursor" Value="Hand"/>
            <Setter Property="Template">
                <Setter.Value>
                    <ControlTemplate TargetType="RadioButton">
                        <Border x:Name="Bd" Background="Transparent" CornerRadius="6" Padding="{TemplateBinding Padding}">
                            <ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/>
                        </Border>
                        <ControlTemplate.Triggers>
                            <Trigger Property="IsChecked" Value="True">
                                <Setter TargetName="Bd" Property="Background" Value="#2563EB"/>
                                <Setter Property="Foreground" Value="#FFFFFF"/>
                            </Trigger>
                            <MultiTrigger>
                                <MultiTrigger.Conditions>
                                    <Condition Property="IsChecked" Value="False"/>
                                    <Condition Property="IsMouseOver" Value="True"/>
                                </MultiTrigger.Conditions>
                                <Setter TargetName="Bd" Property="Background" Value="#1E293B"/>
                                <Setter Property="Foreground" Value="#FFFFFF"/>
                            </MultiTrigger>
                        </ControlTemplate.Triggers>
                    </ControlTemplate>
                </Setter.Value>
            </Setter>
        </Style>
    </Window.Resources>

    <Grid Background="#F1F5F9">
        <Grid.RowDefinitions>
            <RowDefinition Height="Auto"/>
            <RowDefinition Height="*"/>
            <RowDefinition Height="Auto"/>
        </Grid.RowDefinitions>

        <!-- Hero Header with Gradient & Vector Mark -->
        <Border Grid.Row="0" Padding="24,15">
            <Border.Background>
                <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">
                    <GradientStop Color="#0B1120" Offset="0.0"/>
                    <GradientStop Color="#111C38" Offset="0.55"/>
                    <GradientStop Color="#172554" Offset="1.0"/>
                </LinearGradientBrush>
            </Border.Background>
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="Auto"/>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>

                <!-- App Mark (Shield + Check Vector) -->
                <Border Grid.Column="0" Width="44" Height="44" CornerRadius="11" Margin="0,0,14,0" VerticalAlignment="Center">
                    <Border.Background>
                        <LinearGradientBrush StartPoint="0,0" EndPoint="1,1">
                            <GradientStop Color="#3B82F6" Offset="0.0"/>
                            <GradientStop Color="#1D4ED8" Offset="1.0"/>
                        </LinearGradientBrush>
                    </Border.Background>
                    <Viewbox Width="24" Height="24">
                        <Canvas Width="24" Height="24">
                            <Path Data="M12,2 L4,5.5 V11.5 C4,16.8 7.4,21.5 12,23 C16.6,21.5 20,16.8 20,11.5 V5.5 Z" Stroke="#FFFFFF" StrokeThickness="1.8" Fill="Transparent" StrokeLineJoin="Round"/>
                            <Path Data="M8.5,12.2 L11,14.7 L15.8,9.5" Stroke="#FFFFFF" StrokeThickness="2" StrokeStartLineCap="Round" StrokeEndLineCap="Round" StrokeLineJoin="Round"/>
                        </Canvas>
                    </Viewbox>
                </Border>

                <!-- Title + Version Pill + Subtitle -->
                <StackPanel Grid.Column="1" VerticalAlignment="Center">
                    <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
                        <TextBlock x:Name="TxtHeaderTitle" Text="Job Search Agent Skill" Foreground="#FFFFFF" FontSize="19" FontWeight="Bold" VerticalAlignment="Center"/>
                        <Border Background="#1E3A8A" BorderBrush="#3B82F6" BorderThickness="1" CornerRadius="10" Padding="8,2" Margin="10,1,0,0" VerticalAlignment="Center">
                            <TextBlock x:Name="TxtBadgeVersion" Text="v1.2.1" Foreground="#BFDBFE" FontSize="10.5" FontWeight="SemiBold"/>
                        </Border>
                    </StackPanel>
                    <TextBlock x:Name="TxtHeaderSubtitle" Text="Safe, structured AI job search setup" Foreground="#94A3B8" FontSize="12" Margin="0,4,0,0" TextWrapping="Wrap"/>
                </StackPanel>

                <!-- Segmented Language Toggle (EN | ES) -->
                <Border Grid.Column="2" Background="#0F172A" BorderBrush="#334155" BorderThickness="1" CornerRadius="8" Padding="3" VerticalAlignment="Center" Margin="14,0,0,0">
                    <StackPanel Orientation="Horizontal">
                        <RadioButton x:Name="RbLangEn" GroupName="Lang" Content="EN" Style="{StaticResource LangPill}"/>
                        <RadioButton x:Name="RbLangEs" GroupName="Lang" Content="ES" Style="{StaticResource LangPill}" Margin="2,0,0,0"/>
                    </StackPanel>
                </Border>
            </Grid>
        </Border>

        <!-- Main Body -->
        <ScrollViewer x:Name="ScrollMain" Grid.Row="1" Background="#F1F5F9" VerticalScrollBarVisibility="Auto" Padding="24,14,24,6">
            <StackPanel>
                <!-- Step 1: Workspace Folder -->
                <Border Style="{StaticResource CardBorder}">
                    <StackPanel>
                        <StackPanel Orientation="Horizontal" Margin="0,0,0,4">
                            <Border Style="{StaticResource StepBadge}">
                                <TextBlock Text="1" FontSize="12" FontWeight="Bold" Foreground="#2563EB" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <TextBlock x:Name="TxtStep1Title" FontSize="14" FontWeight="SemiBold" Foreground="#0F172A" VerticalAlignment="Center"/>
                        </StackPanel>
                        <TextBlock x:Name="TxtStep1Hint" FontSize="11.5" Foreground="#64748B" Margin="34,0,0,8" TextWrapping="Wrap"/>
                        <Grid Margin="34,0,0,0">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="Auto"/>
                            </Grid.ColumnDefinitions>
                            <TextBox x:Name="TxtFolderPath" Grid.Column="0" Style="{StaticResource ModernTextBox}"/>
                            <Button x:Name="BtnBrowseFolder" Grid.Column="1" Style="{StaticResource SecondaryBtn}" Margin="10,0,0,0" Height="36"/>
                        </Grid>
                    </StackPanel>
                </Border>

                <!-- Step 2: Current CV -->
                <Border Style="{StaticResource CardBorder}">
                    <StackPanel>
                        <StackPanel Orientation="Horizontal" Margin="0,0,0,4">
                            <Border Style="{StaticResource StepBadge}">
                                <TextBlock Text="2" FontSize="12" FontWeight="Bold" Foreground="#2563EB" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <TextBlock x:Name="TxtStep2Title" FontSize="14" FontWeight="SemiBold" Foreground="#0F172A" VerticalAlignment="Center"/>
                        </StackPanel>
                        <TextBlock x:Name="TxtStep2Hint" FontSize="11.5" Foreground="#64748B" Margin="34,0,0,8" TextWrapping="Wrap"/>
                        <Grid Margin="34,0,0,0">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="Auto"/>
                            </Grid.ColumnDefinitions>
                            <TextBox x:Name="TxtCvPath" Grid.Column="0" Style="{StaticResource ModernTextBox}" Foreground="#64748B" IsReadOnly="True"/>
                            <Button x:Name="BtnPickCv" Grid.Column="1" Style="{StaticResource SecondaryBtn}" Margin="10,0,0,0" Height="36"/>
                        </Grid>
                    </StackPanel>
                </Border>

                <!-- Step 3: Smart AI Agent Auto-Detection & Install -->
                <Border Style="{StaticResource CardBorder}">
                    <StackPanel>
                        <StackPanel Orientation="Horizontal" Margin="0,0,0,4">
                            <Border Style="{StaticResource StepBadge}">
                                <TextBlock Text="3" FontSize="12" FontWeight="Bold" Foreground="#2563EB" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <TextBlock x:Name="TxtStep3Title" FontSize="14" FontWeight="SemiBold" Foreground="#0F172A" VerticalAlignment="Center"/>
                        </StackPanel>
                        <TextBlock x:Name="TxtStep3Hint" FontSize="11.5" Foreground="#64748B" Margin="34,0,0,8" TextWrapping="Wrap"/>

                        <Grid Margin="34,0,0,4">
                            <Grid.ColumnDefinitions>
                                <ColumnDefinition Width="*"/>
                                <ColumnDefinition Width="*"/>
                            </Grid.ColumnDefinitions>

                            <!-- Antigravity Card -->
                            <Border Grid.Column="0" Background="#F8FAFC" BorderBrush="#E2E8F0" BorderThickness="1" CornerRadius="8" Padding="11,9" Margin="0,0,6,0">
                                <CheckBox x:Name="ChkAntigravity" Style="{StaticResource ModernCheckBox}">
                                    <StackPanel>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="*"/>
                                                <ColumnDefinition Width="Auto"/>
                                            </Grid.ColumnDefinitions>
                                            <TextBlock x:Name="TxtAgyLabel" Grid.Column="0" FontWeight="SemiBold" FontSize="12.5" Foreground="#0F172A" VerticalAlignment="Center"/>
                                            <Border x:Name="BdgAgy" Grid.Column="1" CornerRadius="8" BorderThickness="1" Padding="7,1.5" VerticalAlignment="Center" Margin="6,0,0,0">
                                                <TextBlock x:Name="TxtAgyBadge" FontSize="10" FontWeight="SemiBold"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock x:Name="TxtAgyPath" FontSize="10.5" Foreground="#64748B" FontFamily="Consolas" Margin="0,3,0,0" TextTrimming="CharacterEllipsis"/>
                                    </StackPanel>
                                </CheckBox>
                            </Border>

                            <!-- Claude Code Card -->
                            <Border Grid.Column="1" Background="#F8FAFC" BorderBrush="#E2E8F0" BorderThickness="1" CornerRadius="8" Padding="11,9" Margin="6,0,0,0">
                                <CheckBox x:Name="ChkClaude" Style="{StaticResource ModernCheckBox}">
                                    <StackPanel>
                                        <Grid>
                                            <Grid.ColumnDefinitions>
                                                <ColumnDefinition Width="*"/>
                                                <ColumnDefinition Width="Auto"/>
                                            </Grid.ColumnDefinitions>
                                            <TextBlock x:Name="TxtClaudeLabel" Grid.Column="0" FontWeight="SemiBold" FontSize="12.5" Foreground="#0F172A" VerticalAlignment="Center"/>
                                            <Border x:Name="BdgClaude" Grid.Column="1" CornerRadius="8" BorderThickness="1" Padding="7,1.5" VerticalAlignment="Center" Margin="6,0,0,0">
                                                <TextBlock x:Name="TxtClaudeBadge" FontSize="10" FontWeight="SemiBold"/>
                                            </Border>
                                        </Grid>
                                        <TextBlock x:Name="TxtClaudePath" FontSize="10.5" Foreground="#64748B" FontFamily="Consolas" Margin="0,3,0,0" TextTrimming="CharacterEllipsis"/>
                                    </StackPanel>
                                </CheckBox>
                            </Border>
                        </Grid>

                        <!-- Update Existing Skill (shown only when an existing installation is detected) -->
                        <Border x:Name="PanelUpdateSkill" BorderBrush="#E2E8F0" BorderThickness="0,1,0,0" Margin="34,10,0,0" Padding="0,10,0,0">
                            <CheckBox x:Name="ChkUpdateSkill" IsChecked="False" Style="{StaticResource ModernCheckBox}">
                                <TextBlock x:Name="TxtUpdateSkillLabel" FontSize="11.5" Foreground="#475569" TextWrapping="Wrap"/>
                            </CheckBox>
                        </Border>
                    </StackPanel>
                </Border>

                <!-- Privacy Guarantee Pill -->
                <Border Background="#ECFDF5" BorderBrush="#A7F3D0" BorderThickness="1" CornerRadius="10" Padding="14,9" Margin="0,0,0,10">
                    <StackPanel Orientation="Horizontal" VerticalAlignment="Center">
                        <Viewbox Width="16" Height="16" Margin="0,0,10,0" VerticalAlignment="Center">
                            <Canvas Width="24" Height="24">
                                <Path Data="M12,2 L4,5.5 V11.5 C4,16.8 7.4,21.5 12,23 C16.6,21.5 20,16.8 20,11.5 V5.5 Z" Stroke="#047857" StrokeThickness="2" Fill="Transparent"/>
                                <Path Data="M9,12 L11.2,14.2 L15.5,9.5" Stroke="#047857" StrokeThickness="2.2" StrokeStartLineCap="Round" StrokeEndLineCap="Round"/>
                            </Canvas>
                        </Viewbox>
                        <TextBlock x:Name="TxtPrivacyBanner" FontSize="11.5" FontWeight="Medium" Foreground="#065F46" TextWrapping="Wrap" VerticalAlignment="Center"/>
                    </StackPanel>
                </Border>

                <!-- Result & Starter Prompt Panel -->
                <Border x:Name="PanelResult" Style="{StaticResource CardBorder}" Visibility="Collapsed" Background="#F0FDF4" BorderBrush="#86EFAC">
                    <StackPanel>
                        <StackPanel Orientation="Horizontal" Margin="0,0,0,8">
                            <Border Width="22" Height="22" CornerRadius="11" Background="#059669" Margin="0,0,9,0">
                                <TextBlock Text="✓" Foreground="#FFFFFF" FontSize="12" FontWeight="Bold" HorizontalAlignment="Center" VerticalAlignment="Center"/>
                            </Border>
                            <TextBlock x:Name="TxtResultTitle" FontSize="13.5" FontWeight="Bold" Foreground="#065F46" VerticalAlignment="Center"/>
                        </StackPanel>
                        <TextBlock x:Name="TxtInstallSummary" FontSize="11.5" Foreground="#166534" TextWrapping="Wrap" Margin="31,0,0,10" LineHeight="18"/>
                        <Border Background="#0F172A" BorderBrush="#1E293B" BorderThickness="1" CornerRadius="8" Padding="10" Margin="31,0,0,0">
                            <TextBox x:Name="TxtStarterPrompt" MinHeight="78" MaxHeight="145" VerticalScrollBarVisibility="Auto" TextWrapping="Wrap" IsReadOnly="True" Background="Transparent" Foreground="#E2E8F0" BorderThickness="0" FontFamily="Consolas" FontSize="11.5"/>
                        </Border>
                        <StackPanel Orientation="Horizontal" Margin="31,10,0,0">
                            <Button x:Name="BtnCopyPrompt" Style="{StaticResource SuccessBtn}"/>
                            <Button x:Name="BtnOpenFolder" Style="{StaticResource SecondaryBtn}" Margin="10,0,0,0"/>
                        </StackPanel>
                    </StackPanel>
                </Border>
            </StackPanel>
        </ScrollViewer>

        <!-- Footer Action Bar -->
        <Border Grid.Row="2" Background="#FFFFFF" BorderBrush="#E2E8F0" BorderThickness="0,1,0,0" Padding="24,13">
            <Grid>
                <Grid.ColumnDefinitions>
                    <ColumnDefinition Width="*"/>
                    <ColumnDefinition Width="Auto"/>
                </Grid.ColumnDefinitions>
                <StackPanel Grid.Column="0" Orientation="Horizontal" VerticalAlignment="Center" Margin="0,0,14,0">
                    <Ellipse x:Name="StatusDot" Width="8" Height="8" Fill="#2563EB" Margin="0,1,8,0" VerticalAlignment="Center"/>
                    <TextBlock x:Name="TxtStatus" FontSize="11.5" Foreground="#475569" VerticalAlignment="Center" TextWrapping="Wrap"/>
                </StackPanel>
                <StackPanel Grid.Column="1" Orientation="Horizontal">
                    <Button x:Name="BtnClose" Style="{StaticResource SecondaryBtn}" Margin="0,0,10,0"/>
                    <Button x:Name="BtnInstall" Style="{StaticResource PrimaryBtn}"/>
                </StackPanel>
            </Grid>
        </Border>
    </Grid>
</Window>
'@

$Reader = New-Object System.Xml.XmlNodeReader $Xaml
$Window = [Windows.Markup.XamlReader]::Load($Reader)

$TxtHeaderTitle      = $Window.FindName('TxtHeaderTitle')
$ScrollMain          = $Window.FindName('ScrollMain')
$TxtBadgeVersion     = $Window.FindName('TxtBadgeVersion')
$TxtHeaderSubtitle   = $Window.FindName('TxtHeaderSubtitle')
$RbLangEn            = $Window.FindName('RbLangEn')
$RbLangEs            = $Window.FindName('RbLangEs')
$TxtStep1Title       = $Window.FindName('TxtStep1Title')
$TxtStep1Hint        = $Window.FindName('TxtStep1Hint')
$TxtFolderPath       = $Window.FindName('TxtFolderPath')
$BtnBrowseFolder     = $Window.FindName('BtnBrowseFolder')
$TxtStep2Title       = $Window.FindName('TxtStep2Title')
$TxtStep2Hint        = $Window.FindName('TxtStep2Hint')
$TxtCvPath           = $Window.FindName('TxtCvPath')
$BtnPickCv           = $Window.FindName('BtnPickCv')
$TxtStep3Title       = $Window.FindName('TxtStep3Title')
$TxtStep3Hint        = $Window.FindName('TxtStep3Hint')
$ChkAntigravity      = $Window.FindName('ChkAntigravity')
$TxtAgyLabel         = $Window.FindName('TxtAgyLabel')
$TxtAgyPath          = $Window.FindName('TxtAgyPath')
$BdgAgy              = $Window.FindName('BdgAgy')
$TxtAgyBadge         = $Window.FindName('TxtAgyBadge')
$ChkClaude           = $Window.FindName('ChkClaude')
$TxtClaudeLabel      = $Window.FindName('TxtClaudeLabel')
$TxtClaudePath       = $Window.FindName('TxtClaudePath')
$BdgClaude           = $Window.FindName('BdgClaude')
$TxtClaudeBadge      = $Window.FindName('TxtClaudeBadge')
$PanelUpdateSkill    = $Window.FindName('PanelUpdateSkill')
$ChkUpdateSkill      = $Window.FindName('ChkUpdateSkill')
$TxtUpdateSkillLabel = $Window.FindName('TxtUpdateSkillLabel')
$TxtPrivacyBanner    = $Window.FindName('TxtPrivacyBanner')
$PanelResult         = $Window.FindName('PanelResult')
$TxtResultTitle      = $Window.FindName('TxtResultTitle')
$TxtInstallSummary   = $Window.FindName('TxtInstallSummary')
$TxtStarterPrompt    = $Window.FindName('TxtStarterPrompt')
$BtnCopyPrompt       = $Window.FindName('BtnCopyPrompt')
$BtnOpenFolder       = $Window.FindName('BtnOpenFolder')
$StatusDot           = $Window.FindName('StatusDot')
$TxtStatus           = $Window.FindName('TxtStatus')
$BtnClose            = $Window.FindName('BtnClose')
$BtnInstall          = $Window.FindName('BtnInstall')

function Set-StatusBadge {
    param($Border, $TextBlock, [string]$State, [hashtable]$Text)
    switch ($State) {
        'installed' {
            $Border.Background  = '#ECFDF5'
            $Border.BorderBrush = '#A7F3D0'
            $TextBlock.Foreground = '#047857'
            $TextBlock.Text       = $Text.BadgeInstalled
        }
        'detected' {
            $Border.Background  = '#EFF6FF'
            $Border.BorderBrush = '#BFDBFE'
            $TextBlock.Foreground = '#1D4ED8'
            $TextBlock.Text       = $Text.BadgeDetected
        }
        default {
            $Border.Background  = '#F1F5F9'
            $Border.BorderBrush = '#E2E8F0'
            $TextBlock.Foreground = '#64748B'
            $TextBlock.Text       = $Text.BadgeNotFound
        }
    }
}

function Update-AgentDetection {
    param([string]$Lang)
    $s = $Strings[$Lang]
    $skillName = if ($Lang -eq 'es') { 'postular-empleos' } else { 'job-search-assistant' }

    $agySkillPath    = Join-Path $env:USERPROFILE ".gemini\config\skills\$skillName\SKILL.md"
    $claudeSkillPath = Join-Path $env:USERPROFILE ".claude\skills\$skillName\SKILL.md"

    $agyInstalled    = Test-Path -LiteralPath $agySkillPath -PathType Leaf
    $claudeInstalled = Test-Path -LiteralPath $claudeSkillPath -PathType Leaf
    $agyAppFound     = $agyInstalled -or (Test-Path -LiteralPath (Join-Path $env:USERPROFILE '.gemini') -PathType Container) -or ($null -ne (Get-Command 'agy' -ErrorAction SilentlyContinue))
    $claudeAppFound  = $claudeInstalled -or (Test-Path -LiteralPath (Join-Path $env:USERPROFILE '.claude') -PathType Container) -or ($null -ne (Get-Command 'claude' -ErrorAction SilentlyContinue))

    $Script:AgyHasSkill    = $agyInstalled
    $Script:ClaudeHasSkill = $claudeInstalled

    $agyState    = if ($agyInstalled) { 'installed' } elseif ($agyAppFound) { 'detected' } else { 'none' }
    $claudeState = if ($claudeInstalled) { 'installed' } elseif ($claudeAppFound) { 'detected' } else { 'none' }

    Set-StatusBadge -Border $BdgAgy    -TextBlock $TxtAgyBadge    -State $agyState    -Text $s
    Set-StatusBadge -Border $BdgClaude -TextBlock $TxtClaudeBadge -State $claudeState -Text $s

    # Auto-select only detected agents that do NOT already have the skill installed
    $ChkAntigravity.IsChecked = ($agyState -eq 'detected')
    $ChkClaude.IsChecked      = ($claudeState -eq 'detected')

    # Show "Update SKILL.md" only if an existing installation is detected (globally or in selected workspace)
    $wsDir = $TxtFolderPath.Text.Trim()
    $wsHasSkill = (-not [string]::IsNullOrWhiteSpace($wsDir)) -and (Test-Path -LiteralPath (Join-Path (Join-Path $wsDir $skillName) 'SKILL.md') -PathType Leaf)
    $anyInstalled = $agyInstalled -or $claudeInstalled -or $wsHasSkill
    $PanelUpdateSkill.Visibility = if ($anyInstalled) { 'Visible' } else { 'Collapsed' }
    if (-not $anyInstalled) { $ChkUpdateSkill.IsChecked = $false }

    if (($agyInstalled -or $claudeInstalled) -and ($agyState -ne 'detected') -and ($claudeState -ne 'detected')) {
        $TxtStep3Hint.Text = $s.Step3HintAlready
    } elseif ($agyAppFound -or $claudeAppFound) {
        $TxtStep3Hint.Text = $s.Step3HintNew
    } else {
        $TxtStep3Hint.Text = $s.Step3HintNone
    }
    Update-PrimaryButtonLabel
}

function Update-PrimaryButtonLabel {
    $s = $Strings[$Script:CurrentLang]
    $wsDir = $TxtFolderPath.Text.Trim()
    $wsExists = (-not [string]::IsNullOrWhiteSpace($wsDir)) -and (Test-Path -LiteralPath $wsDir -PathType Container)
    if ([bool]$ChkUpdateSkill.IsChecked) {
        $BtnInstall.Content = $s.UpdateBtn
    } elseif ($wsExists) {
        $BtnInstall.Content = $s.InstallOnlyBtn
    } else {
        $BtnInstall.Content = $s.InstallBtn
    }
}

function Update-UiLanguage {
    param([string]$Lang)
    $Script:CurrentLang = $Lang
    $s = $Strings[$Lang]
    $Window.Title             = $s.WindowTitle
    $TxtHeaderTitle.Text      = $s.HeaderTitle
    $TxtBadgeVersion.Text     = $s.BadgeVersion
    $TxtHeaderSubtitle.Text   = $s.HeaderSubtitle
    $TxtStep1Title.Text       = $s.Step1Title
    $TxtStep1Hint.Text        = $s.Step1Hint
    $BtnBrowseFolder.Content  = $s.BrowseBtn
    $TxtStep2Title.Text       = $s.Step2Title
    $TxtStep2Hint.Text        = $s.Step2Hint
    $BtnPickCv.Content        = $s.PickCvBtn
    $TxtStep3Title.Text       = $s.Step3Title
    $TxtAgyLabel.Text         = $s.AntigravityChk
    $TxtAgyPath.Text          = $s.AntigravityPath
    $TxtClaudeLabel.Text      = $s.ClaudeChk
    $TxtClaudePath.Text       = $s.ClaudePath
    $TxtUpdateSkillLabel.Text = $s.UpdateSkillChk
    $TxtPrivacyBanner.Text    = $s.PrivacyBanner
    $BtnInstall.Content       = $s.InstallBtn
    $TxtResultTitle.Text      = $s.ResultTitle
    $BtnCopyPrompt.Content    = $s.CopyBtn
    $BtnOpenFolder.Content    = $s.OpenFolderBtn
    $BtnClose.Content         = $s.CloseBtn

    if (-not $Script:UserEditedFolder) {
        $TxtFolderPath.Text = Join-Path $DocsDir $s.DefaultFolderName
    }
    if ([string]::IsNullOrWhiteSpace($Script:SelectedCvPath)) {
        $TxtCvPath.Text = $s.CvPlaceholder
    }
    if ($PanelResult.Visibility -ne 'Visible') {
        $TxtStatus.Text = $s.StatusReady
    }
    Update-AgentDetection -Lang $Lang
}

# Never open taller or wider than the visible screen area (small laptops at 125%/150% scaling).
$Window.MaxHeight = [System.Windows.SystemParameters]::WorkArea.Height
$Window.MaxWidth  = [System.Windows.SystemParameters]::WorkArea.Width

if ($InitialLang -eq 'es') { $RbLangEs.IsChecked = $true } else { $RbLangEn.IsChecked = $true }
Update-UiLanguage -Lang $InitialLang

$RbLangEn.Add_Checked({ Update-UiLanguage -Lang 'en' })
$RbLangEs.Add_Checked({ Update-UiLanguage -Lang 'es' })

$ChkUpdateSkill.Add_Checked({
    if ($Script:AgyHasSkill)    { $ChkAntigravity.IsChecked = $true }
    if ($Script:ClaudeHasSkill) { $ChkClaude.IsChecked      = $true }
    Update-PrimaryButtonLabel
})
$ChkUpdateSkill.Add_Unchecked({
    if ($Script:AgyHasSkill)    { $ChkAntigravity.IsChecked = $false }
    if ($Script:ClaudeHasSkill) { $ChkClaude.IsChecked      = $false }
    Update-PrimaryButtonLabel
})

$TxtFolderPath.Add_TextChanged({
    $enDef = Join-Path $DocsDir $Strings['en'].DefaultFolderName
    $esDef = Join-Path $DocsDir $Strings['es'].DefaultFolderName
    if ($TxtFolderPath.Text -ne $enDef -and $TxtFolderPath.Text -ne $esDef) {
        $Script:UserEditedFolder = $true
    }
    Update-PrimaryButtonLabel
})

$BtnBrowseFolder.Add_Click({
    $s = $Strings[$Script:CurrentLang]
    $dlg = New-Object System.Windows.Forms.FolderBrowserDialog
    $dlg.Description = $s.DialogFolder
    $dlg.SelectedPath = if (-not [string]::IsNullOrWhiteSpace($TxtFolderPath.Text) -and (Test-Path -LiteralPath $TxtFolderPath.Text -PathType Container)) { $TxtFolderPath.Text } else { $DocsDir }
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
        $targetDir = Resolve-Workspace -Path $targetDir -Text $s
        $lang = $Script:CurrentLang
        $skillName   = if ($lang -eq 'es') { 'postular-empleos' } else { 'job-search-assistant' }
        $trackerSrc  = if ($lang -eq 'es') { Join-Path $RepoRoot 'templates\es\tracker_postulaciones.template.md' } else { Join-Path $RepoRoot 'templates\en\job_tracker.template.md' }
        $trackerDst  = if ($lang -eq 'es') { Join-Path $targetDir 'tracker_postulaciones.md' } else { Join-Path $targetDir 'job_tracker.md' }
        $latexSrc    = if ($lang -eq 'es') { Join-Path $RepoRoot 'templates\es\cv_base_ats.tex' } else { Join-Path $RepoRoot 'templates\en\cv_base_ats.tex' }
        $skillSrcDir = Join-Path $RepoRoot "skills\$skillName"

        New-Item -ItemType Directory -Force -Path $targetDir, (Join-Path $targetDir 'cvs') | Out-Null
        $summaryLines = New-Object System.Collections.Generic.List[string]
        $summaryLines.Add('✓ ' + ($s.SumWorkspace -f $targetDir))

        # 1. Skill folder inside the private workspace (fallback if the agent does not auto-discover global skills)
        $allowUpdate = [bool]$ChkUpdateSkill.IsChecked
        $localSkillDir = Join-Path $targetDir $skillName
        $res = Install-SkillFolder -Source $skillSrcDir -Destination $localSkillDir -AllowUpdate $allowUpdate
        if ($res.Status -eq 'installed')     { $summaryLines.Add('✓ ' + ($s.SumSkill -f $localSkillDir)) }
        elseif ($res.Status -eq 'updated')   { $summaryLines.Add('✓ ' + ($s.SumSkillUpdated -f $localSkillDir, $res.Backup)) }
        elseif ($res.Status -eq 'current')   { $summaryLines.Add('• ' + ($s.SumSkillCurrent -f $localSkillDir)) }
        else                                 { $summaryLines.Add('• ' + ($s.SumSkillKept -f $localSkillDir)) }

        # 2. Tracker template, never overwriting an existing tracker
        $trackerExisted = Test-Path -LiteralPath $trackerDst
        if (-not $trackerExisted) {
            Copy-Item -LiteralPath $trackerSrc -Destination $trackerDst
            $summaryLines.Add('✓ ' + ($s.SumTracker -f (Split-Path -Leaf $trackerDst)))
        } else {
            $summaryLines.Add('• ' + $s.TrackerKept)
        }

        # 3. Optional ATS LaTeX template, never overwriting an edited copy
        $tplDst = Join-Path (Join-Path $targetDir 'templates') 'cv_base_ats.tex'
        if ((Test-Path -LiteralPath $latexSrc) -and -not (Test-Path -LiteralPath $tplDst)) {
            New-Item -ItemType Directory -Force -Path (Join-Path $targetDir 'templates') | Out-Null
            Copy-Item -LiteralPath $latexSrc -Destination $tplDst
        }

        # 4. Copy of the user's resume (the original is never modified; an existing file is never overwritten)
        $copiedCvName = ''
        if (-not [string]::IsNullOrWhiteSpace($Script:SelectedCvPath) -and (Test-Path -LiteralPath $Script:SelectedCvPath -PathType Leaf)) {
            $cvSrc = [IO.Path]::GetFullPath($Script:SelectedCvPath)
            if ([string]::Equals([IO.Path]::GetDirectoryName($cvSrc).TrimEnd('\'), $targetDir, [StringComparison]::OrdinalIgnoreCase)) {
                $copiedCvName = Split-Path -Leaf $cvSrc
                $summaryLines.Add('• ' + ($s.SumCvSame -f $copiedCvName))
            } else {
                $cvDst = Get-UniquePath -Directory $targetDir -FileName (Split-Path -Leaf $cvSrc)
                Copy-Item -LiteralPath $cvSrc -Destination $cvDst
                $copiedCvName = Split-Path -Leaf $cvDst
                $summaryLines.Add('✓ ' + ($s.SumCv -f $copiedCvName))
            }
        }

        # 5. Optional global installs (Antigravity & Claude Code), never overwriting unless opted in
        $globalTargets = @()
        if ($ChkAntigravity.IsChecked) { $globalTargets += (Join-Path $env:USERPROFILE ".gemini\config\skills\$skillName") }
        if ($ChkClaude.IsChecked)      { $globalTargets += (Join-Path $env:USERPROFILE ".claude\skills\$skillName") }
        foreach ($dest in $globalTargets) {
            $res = Install-SkillFolder -Source $skillSrcDir -Destination $dest -AllowUpdate $allowUpdate
            if ($res.Status -eq 'installed')     { $summaryLines.Add('✓ ' + ($s.SumSkill -f $dest)) }
            elseif ($res.Status -eq 'updated')   { $summaryLines.Add('✓ ' + ($s.SumSkillUpdated -f $dest, $res.Backup)) }
            elseif ($res.Status -eq 'current')   { $summaryLines.Add('• ' + ($s.SumSkillCurrent -f $dest)) }
            else                                 { $summaryLines.Add('• ' + ($s.SumSkillKept -f $dest)) }
        }

        $promptText = if ($trackerExisted -or $allowUpdate) {
            $s.PromptExisting
        } elseif ($copiedCvName) {
            [string]::Format($s.PromptWithCv, $copiedCvName)
        } else {
            $s.PromptNoCv
        }
        $TxtInstallSummary.Text = ($summaryLines -join "`r`n")
        $TxtStarterPrompt.Text  = $promptText
        $BtnCopyPrompt.Content  = $s.CopyBtn
        $PanelResult.Visibility = 'Visible'
        $Window.UpdateLayout()
        $ScrollMain.ScrollToBottom()
        $StatusDot.Fill         = '#059669'
        $TxtStatus.Text         = $s.StatusDone
        $Script:LastWorkspace   = $targetDir
        Update-AgentDetection -Lang $lang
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
    if ($Script:LastWorkspace -and (Test-Path -LiteralPath $Script:LastWorkspace -PathType Container)) {
        Start-Process -FilePath 'explorer.exe' -ArgumentList ('"{0}"' -f $Script:LastWorkspace)
    }
})

$BtnClose.Add_Click({ $Window.Close() })

$Window.ShowDialog() | Out-Null
