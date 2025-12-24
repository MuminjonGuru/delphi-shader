object frmMain: TfrmMain
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'Delphi Shader'
  ClientHeight = 400
  ClientWidth = 800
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
  object TopPanel: TPanel
    Left = 0
    Top = 0
    Width = 800
    Height = 60
    Align = alTop
    TabOrder = 0
    object Label1: TLabel
      Left = 10
      Top = 10
      Width = 50
      Height = 13
      Caption = 'Framerate'
      Layout = tlCenter
      OnClick = RenderFiles
    end
    object scrQuality: TScrollBar
      Left = 10
      Top = 30
      Width = 200
      Height = 17
      Max = 60
      PageSize = 0
      Position = 20
      TabOrder = 0
      OnChange = scrQualityChange
    end
    object Button1: TButton
      Left = 680
      Top = 10
      Width = 100
      Height = 25
      Caption = 'Save images'
      TabOrder = 1
      OnClick = Button1Click
    end
    object ProgressBar1: TProgressBar
      Left = 220
      Top = 30
      Width = 300
      Height = 17
      Hint = 'Progress of thumbnail rendering (background)'
      ParentShowHint = False
      Smooth = True
      ShowHint = True
      TabOrder = 2
    end
  end
  object BottomPanel: TPanel
    Left = 0
    Top = 340
    Width = 800
    Height = 60
    Align = alBottom
    TabOrder = 1
    object Splitter2: TSplitter
      Left = 0
      Top = 0
      Width = 800
      Height = 4
      Align = alTop
      ResizeStyle = rsUpdate
    end
    object Edit1: TButtonedEdit
      Left = 10
      Top = 10
      Width = 200
      Height = 21
      TextHint = 'All'
      OnChange = Edit1Change
    end
    object ListView1: TListView
      Left = 10
      Top = 40
      Width = 780
      Height = 10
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
    end
  end
  object LeftPanel: TPanel
    Left = 0
    Top = 60
    Width = 160
    Height = 280
    Align = alLeft
    TabOrder = 2
    object ThumbnailPanel: TPanel
      Left = 10
      Top = 10
      Width = 140
      Height = 140
      Caption = 'Current Shader'
      BevelOuter = bvNone
      BorderWidth = 2
      Color = clGray
      TabOrder = 0
      object ThumbnailImage: TPaintBox32
        Left = 2
        Top = 2
        Width = 136
        Height = 136
        Align = alClient
        TabOrder = 0
        OnPaintBuffer = ThumbnailImagePaintBuffer
      end
    end
  end
  object pb: TPaintBox32
    Left = 160
    Top = 60
    Width = 640
    Height = 280
    Align = alClient
    TabOrder = 3
    OnDblClick = pbDblClick
    OnMouseDown = pbMouseDown
    OnMouseMove = pbMouseMove
    OnMouseUp = pbMouseUp
    OnPaintBuffer = pbPaintBuffer
  end
  object StatusBar1: TStatusBar
    Left = 0
    Top = 381
    Width = 800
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
