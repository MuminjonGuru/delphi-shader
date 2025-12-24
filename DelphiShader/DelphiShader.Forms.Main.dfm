object frmMain: TfrmMain
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Delphi Shader'
  ClientHeight = 307
  ClientWidth = 677
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCloseQuery = FormCloseQuery
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object PanelTop: TPanel
    Left = 0
    Top = 0
    Width = 677
    Height = 50
    Align = alTop
    TabOrder = 0
    ExplicitWidth = 677
    ExplicitHeight = 50
    object Panel1: TPanel
      Left = 1
      Top = 1
      Width = 159
      Height = 48
      Align = alLeft
      BevelOuter = bvNone
      BorderWidth = 4
      TabOrder = 0
      object Label1: TLabel
        AlignWithMargins = True
        Left = 7
        Top = 7
        Width = 50
        Height = 13
        Align = alTop
        Caption = 'Framerate'
        Layout = tlCenter
        OnClick = RenderFiles
      end
      object scrQuality: TScrollBar
        Left = 4
        Top = 23
        Width = 151
        Height = 17
        Align = alTop
        Max = 60
        PageSize = 0
        Position = 20
        TabOrder = 0
        OnChange = scrQualityChange
      end
    end
    object Edit1: TButtonedEdit
      AlignWithMargins = True
      Left = 164
      Top = 4
      Width = 300
      Height = 21
      Align = alLeft
      TabOrder = 1
      TextHint = 'All'
      OnChange = Edit1Change
    end
    object ProgressBar1: TProgressBar
      Left = 468
      Top = 4
      Width = 150
      Height = 17
      Hint = 'Progress of thumbnail rendering (background)'
      Align = alLeft
      ParentShowHint = False
      Smooth = True
      ShowHint = True
      TabOrder = 2
      ExplicitTop = 494
    end
    object Button1: TButton
      Left = 622
      Top = 4
      Width = 100
      Height = 25
      Align = alRight
      Caption = 'Save images'
      TabOrder = 3
      OnClick = Button1Click
      ExplicitTop = 469
    end
  end
  object PanelLeft: TPanel
    Left = 0
    Top = 50
    Width = 161
    Height = 238
    Align = alLeft
    TabOrder = 1
    ExplicitHeight = 238
    object Image1: TImage
      Left = 10
      Top = 10
      Width = 140
      Height = 140
      Align = alClient
      Center = True
      Stretch = True
    end
  end
  object Splitter1: TSplitter
    Left = 161
    Top = 50
    Width = 4
    Height = 238
    ResizeStyle = rsUpdate
    ExplicitLeft = 185
    ExplicitTop = 33
    ExplicitHeight = 414
  end
  object pb: TPaintBox32
    Left = 165
    Top = 50
    Width = 512
    Height = 238
    Align = alClient
    TabOrder = 2
    OnDblClick = pbDblClick
    OnMouseDown = pbMouseDown
    OnMouseMove = pbMouseMove
    OnMouseUp = pbMouseUp
    OnPaintBuffer = pbPaintBuffer
    ExplicitHeight = 512
  end
  object PanelBottom: TPanel
    Left = 0
    Top = 288
    Width = 677
    Height = 100
    Align = alBottom
    TabOrder = 3
    ExplicitWidth = 677
    ExplicitHeight = 100
    object ListView1: TListView
      Left = 1
      Top = 1
      Width = 675
      Height = 98
      Align = alClient
      BorderStyle = bsNone
      Columns = <
        item
          AutoSize = True
          Caption = 'Name'
        end
        item
          Caption = 'PPS'
          Width = 70
        end>
      DoubleBuffered = True
      FlatScrollBars = True
      GridLines = True
      HideSelection = False
      IconOptions.Arrangement = iaLeft
      IconOptions.AutoArrange = True
      LargeImages = ThumbnailsLarge
      OwnerData = True
      ReadOnly = True
      RowSelect = True
      ParentDoubleBuffered = False
      ShowColumnHeaders = False
      SmallImages = ThumbnailsLarge
      TabOrder = 0
      ViewStyle = vsReport
      OnClick = ListView1Click
      OnData = ListView1Data
      OnDblClick = ListView1DblClick
      OnSelectItem = ListView1SelectItem
      ExplicitHeight = 393
    end
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 388
    Width = 677
    Height = 19
    Panels = <
      item
        Width = 80
      end
      item
        Alignment = taRightJustify
        Width = 80
      end
      item
        Alignment = taRightJustify
        Width = 50
      end>
    SizeGrip = False
    OnDrawPanel = StatusBar1DrawPanel
    ExplicitTop = 512
  end
  object Timer1: TTimer
    Enabled = False
    Interval = 1
    OnTimer = Timer1Timer
    Left = 80
    Top = 88
  end
  object ApplicationEvents1: TApplicationEvents
    OnException = ApplicationEvents1Exception
    Left = 104
    Top = 160
  end
  object ThumbnailsLarge: TImageList
    Height = 64
    Masked = False
    Width = 64
    Left = 56
    Top = 272
  end
  object ThumbnailsSmall: TImageList
    Left = 56
    Top = 336
  end
end
