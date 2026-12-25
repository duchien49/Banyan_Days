<<<<<<< HEAD
# SCENE & NODE STRUCTURE — Banyan Days
=======
# SCENE & NODE STRUCTURE — START AGAIN
>>>>>>> 59653ee9a706619b3176d0163fb423aac8ceb14f

## Thông tin tài liệu

| Thuộc tính | Nội dung |
| :--- | :--- |
| Phiên bản | 1.0 |
| Trạng thái | Cây scene/node mục tiêu cho MVP; chưa tồn tại trong project production |
| Ngày cập nhật | 01/12/2026 |
| Quy ước tên | File snake_case; node runtime đặt tên PascalCase có nghĩa |

## 1. Cấu trúc thư mục đích

    res://
      project.godot
      scenes/
        app/app_root.tscn
        menu/main_menu.tscn
        world/hub.tscn
        characters/player_character.tscn
        characters/npc_thu.tscn
        characters/customer.tscn
        ui/hud.tscn
        ui/venture_prep.tscn
        ui/order_panel.tscn
        ui/dialogue_panel.tscn
        ui/shift_summary.tscn
        ui/pause_menu.tscn
      scripts/
        app/app_flow.gd
        app/run_session.gd
        domain/economy_service.gd
        domain/venture_service.gd
        domain/objective_dialogue_service.gd
        infrastructure/save_service.gd
        interaction/interactable.gd
        player/player_controller.gd
      assets/
      data/

Đây là chuẩn đặt mới; thư mục placeholder hiện có ở root chưa phải project Godot. Khi khởi tạo thật, đối chiếu Technical Design và giữ thư mục đã kiểm kê.

## 2. Main scene

    AppRoot (Node)
    ├── AppFlow (Node)
    ├── RunSession (Node)
    ├── ScreenHost (Node)
    └── UIRoot (CanvasLayer)
        └── ScreenStack (Control)

AppRoot không bị thay khi đổi menu/world. AppFlow chỉ thay child scene trong ScreenHost. UIRoot luôn ở trên world camera. SaveService là Autoload ngoài cây scene main và không chứa state gameplay.

## 3. Scene menu và gameplay

### MainMenu

    MainMenu (Control)
    ├── Background
    ├── MainPanel
    │   ├── NewGameButton
    │   ├── ContinueButton
    │   ├── SettingsButton (nếu có)
    │   └── QuitButton
    └── ConfirmNewGameDialog

Continue disabled khi chưa có save đã validate. New Game cần xác nhận trước khi thay run hiện tại.

### Hub

    Hub (Node2D)
    ├── WorldRoot (Node2D, y_sort_enabled)
    │   ├── Ground
    │   ├── StaticEnvironment
    │   ├── InteractableProps
    │   ├── NPCs
    │   └── PlayerCharacter (CharacterBody2D)
    │       ├── CollisionShape2D
    │       ├── Sprite / AnimatedSprite2D
    │       ├── InteractionSensor (Area2D)
    │       │   └── CollisionShape2D
    │       └── Camera2D
    └── SceneMarkers

Camera A cố định; lối đi và điểm tương tác theo Location/Level Design. Player anchor ở chân; Y-sort dùng vị trí chân.

### Interactable prop

    Interactable (Area2D hoặc StaticBody2D theo va chạm)
    ├── Sprite2D
    ├── CollisionShape2D
    └── OptionalPromptAnchor (Marker2D)

Script tương tác cung cấp ID, prompt, điều kiện khả dụng và hàm nhận command. Hình ảnh không quyết định quyền gameplay.

## 4. UI scene

    HUD (Control)
    ├── ObjectivePanel
    ├── WalletReadout
    ├── InteractionPrompt
    └── StatusToast

    DialoguePanel (Control)
    ├── SpeakerName
    ├── DialogueText
    └── ChoiceList

Order/recipe, venture prep, shift summary, pause/settings là scene Control riêng được mount trong ScreenStack. Các panel không lưu state run và trả command/result về session/service.

## 5. Quy tắc scene lifecycle

- Một scene có một trách nhiệm chính và một root node phù hợp (Node, Node2D hoặc Control).
- Node con không tìm kiếm global node path tùy tiện; truyền reference lúc tạo hoặc kết nối signal theo owner.
- Kết nối signal trong _ready() theo lifecycle; ngắt nếu đối tượng listener tồn tại lâu hơn UI scene.
- Không dùng absolute node path xuyên các scene khác nhau làm API dữ liệu.
- Scene chỉ đổi khi AppFlow yêu cầu; RunSession tiếp tục tồn tại qua chuyển view.

## 6. Tình trạng hiện tại

Thư mục root scenes/ và scripts/ hiện chỉ có temp.txt 0 byte; chưa có scene tree production. Art prototype riêng trong tai_lieu_doc/Art & Assets/Prototype/GodotArtStyle không phải main scene của game.

---

*Hết Scene & Node Structure.*
