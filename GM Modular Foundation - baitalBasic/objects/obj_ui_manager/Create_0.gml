var testel1 = new UIElement();
testel1.image_index = 3;
var testel2 = new UIElement("charles");
//show_message(testel2)
testel2.image_index = 2;

var testel3 = new UIText();

panel.sprite_width = 256;
panel.sprite_height = 128;

panel.add_element(testel1);
panel.add_element(testel2);
panel.add_element(testel3);

var _gap = 4;
panel.utility_children_layout_horizontal(panel.x + _gap, panel.y + _gap, _gap );

panel.delete_element("charles")