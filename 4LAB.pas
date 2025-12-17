program Natree;

uses
  Crt, System.Collections.Generic;

type
  TTreeNode = class
  public
    Data: string;
    Children: List<TTreeNode>;
    
    constructor Create(Value: string);
    begin
      Data := Value;
      Children := new List<TTreeNode>;
    end;
  end;

var
  treeRoot: TTreeNode;
  selectedMenu: Integer;
  exitProgram: Boolean;

// Поиск узла по значению
function FindNode(TreeNode: TTreeNode; Value: string): TTreeNode;
var
  i: Integer;
begin
  if TreeNode = nil then
  begin
    Result := nil;
    Exit;
  end;
  
  if TreeNode.Data = Value then
  begin
    Result := TreeNode;
    Exit;
  end;
  
  for i := 0 to TreeNode.Children.Count - 1 do
  begin
    Result := FindNode(TreeNode.Children[i], Value);
    if Result <> nil then
      Exit;
  end;
  
  Result := nil;
end;

// Удаление узла и его потомков
procedure DeleteNode(TreeNode: TTreeNode);
var
  i: Integer;
begin
  if TreeNode = nil then Exit;
  
  for i := 0 to TreeNode.Children.Count - 1 do
    DeleteNode(TreeNode.Children[i]);
end;

// Подсчет узлов
function CountNodes(TreeNode: TTreeNode): Integer;
var
  i, count: Integer;
begin
  if TreeNode = nil then
  begin
    Result := 0;
    Exit;
  end;
  
  count := 1;
  for i := 0 to TreeNode.Children.Count - 1 do
    count := count + CountNodes(TreeNode.Children[i]);
  
  Result := count;
end;

// Добавление узла в дерево
procedure AddNodeToTree;
var
  valueStr, parentValueStr: string;
  parentNode: TTreeNode;
begin
  ClrScr;
  
  if treeRoot = nil then
  begin
    Write('Введите значение для корневого узла: ');
    ReadLn(valueStr);
    treeRoot := new TTreeNode(valueStr);
    WriteLn('Корневой узел создан!');
  end
  else
  begin
    Write('Введите значение родительского узла: ');
    ReadLn(parentValueStr);
    Write('Введите значение нового узла: ');
    ReadLn(valueStr);
    
    parentNode := FindNode(treeRoot, parentValueStr);
    
    if parentNode <> nil then
    begin
      parentNode.Children.Add(new TTreeNode(valueStr));
      WriteLn('Узел успешно добавлен!');
    end
    else
      WriteLn('Родительский узел не найден');
  end;
  
  WriteLn('Нажмите любую клавишу');
  ReadKey;
end;

function FindAndRemove(Parent, Current: TTreeNode; Value: string): Boolean;
  var
    i: Integer;
  begin
    Result := False;
    if Current = nil then Exit;
    
    if Current.Data = Value then
    begin
      if Parent = nil then
      begin
        DeleteNode(treeRoot);
        treeRoot := nil;
      end
      else
      begin
        Parent.Children.Remove(Current);
        DeleteNode(Current);
      end;
      Result := True;
      Exit;
    end;
    
    for i := 0 to Current.Children.Count - 1 do
      if FindAndRemove(Current, Current.Children[i], Value) then
      begin
        Result := True;
        Exit;
      end;
  end;

// Удаление узла из дерева
procedure RemoveNodeFromTree;
var
  valueStr: string;

begin
  ClrScr;
  
  if treeRoot = nil then
    WriteLn('Дерево пусто!')
  else
  begin
    Write('Введите значение узла для удаления: ');
    ReadLn(valueStr);
    
    if FindAndRemove(nil, treeRoot, valueStr) then
      WriteLn('Узел и его потомки удалены')
    else
      WriteLn('Узел не найден');
  end;
  
  WriteLn('Нажмите любую клавишу');
  ReadKey;
end;

// Отображение дерева
procedure DisplayTree(TreeNode: TTreeNode; Level: Integer);
var
  i: Integer;
begin
  if TreeNode = nil then Exit;
  
  for i := 1 to Level do Write('  ');
  WriteLn('├─ ', TreeNode.Data, ' [детей: ', TreeNode.Children.Count, ']');
  
  for i := 0 to TreeNode.Children.Count - 1 do
    DisplayTree(TreeNode.Children[i], Level + 1);
end;

procedure ShowTree;
begin
  ClrScr;
  
  if treeRoot = nil then
    WriteLn('Дерево пусто!')
  else
  begin
    WriteLn('Структура N-арного дерева:');
    WriteLn('==========================');
    DisplayTree(treeRoot, 0);
    WriteLn('==========================');
    WriteLn('Всего узлов: ', CountNodes(treeRoot));
  end;
  
  WriteLn('Нажмите любую клавишу');
  ReadKey;
end;

// Очистка дерева
procedure ClearTree;
begin
  ClrScr;
  
  if treeRoot <> nil then
  begin
    DeleteNode(treeRoot);
    treeRoot := nil;
  end;
  
  WriteLn('Дерево полностью очищено');
  WriteLn('Нажмите любую клавишу.');
  ReadKey;
end;

// Отображение меню
procedure DisplayMenu;
begin
  ClrScr;
  WriteLn('=== N-АРНОЕ ДЕРЕВО ===');
  WriteLn;
  
  // Пункт 1
  if selectedMenu = 0 then
    Write('-> ')
  else
    Write('   ');
  WriteLn('1. Добавить узел');
  if treeRoot = nil then
    WriteLn('     [Дерево пустое]')
  else
    WriteLn('     [Всего узлов: ', CountNodes(treeRoot), ']');
    
  WriteLn;
  
  // Пункт 2
  if selectedMenu = 1 then
    Write('-> ')
  else
    Write('   ');
  WriteLn('2. Удалить узел');
  if treeRoot = nil then
    WriteLn('     [Дерево пустое, нечего удалять]')
  else
    WriteLn('     [Готово к удалению]');
    
  WriteLn;
  
  // Пункт 3
  if selectedMenu = 2 then
    Write('-> ')
  else
    Write('   ');
  WriteLn('3. Показать дерево');
  if treeRoot = nil then
    WriteLn('     [Дерево пустое]')
  else
    WriteLn('     [', CountNodes(treeRoot), ' узла(-ов)]');
    
  WriteLn;
  
  // Пункт 4
  if selectedMenu = 3 then
    Write('-> ')
  else
    Write('   ');
  WriteLn('4. Очистить дерево');
  
    
  WriteLn;
  
  // Пункт 5
  if selectedMenu = 4 then
    Write('-> ')
  else
    Write('   ');
  WriteLn('5. Выход');
    
  WriteLn;
  WriteLn('----------------------------------------');
  WriteLn('Управление: W/S');
  WriteLn('Enter - подтвердить выбор');
end;

// Основная программа
begin
  treeRoot := nil;
  selectedMenu := 0;
  exitProgram := False;
  
  repeat
    DisplayMenu;
    
    var key := ReadKey;
    case key of
      'w', 'W', 'ц', 'Ц': // Вверх
        if selectedMenu > 0 then 
          selectedMenu := selectedMenu - 1
        else
          selectedMenu := 4;
          
      's', 'S', 'ы', 'Ы': // Вниз
        if selectedMenu < 4 then 
          selectedMenu := selectedMenu + 1
        else
          selectedMenu := 0;
          
      #13: // Enter - выбор пункта
        case selectedMenu of
          0: AddNodeToTree;
          1: RemoveNodeFromTree;
          2: ShowTree;
          3: ClearTree;
          4: exitProgram := True;
        end;
    end;
    
  until exitProgram;
  
  ClrScr;
  WriteLn('Программа завершена.');
end.