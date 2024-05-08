unit GraphNode;

interface

uses
  LinkedList, LinkedListNode, ObserverObjects;

const
  N_ADD_DEPENDENCY = 'addDependency';

type

  TGraphNode = class
  private
    fItem: TObject;
    fData: TObject;
  public
    Parents: TLinkedList<TGraphNode>;
    Children: TLinkedList<TGraphNode>;
    Counter: Integer;
    constructor Create(); virtual;
    destructor Destroy(); override;

    property Item: TObject read fItem write fItem;
  published
    property Data3: TObject read fData write fData;
  end;

  TGraphNodeIterateEvent = procedure (aNode: TGraphNode) of object;

  TGraphIterator1 = class
  private
    iterator: TLinkedList<TLinkedListItem<TGraphNode>>;
    fOnIterate: TGraphNodeIterateEvent;
  public
    Nodes: TLinkedList<TGraphNode>;
    constructor Create(); virtual;
    destructor Destroy(); override;
    procedure execute();
    property onIterate: TGraphNodeIterateEvent read fOnIterate write fOnIterate;
  end;

  TGraphUtils = class(TSubjectObject)
  private
    procedure doElementRelationChange(aElement: TObject; aNode: TGraphNode);
    procedure addRootNode(aRootNodes: TLinkedList<TGraphNode>; aNode: TGraphNode);
    procedure removeRootNode(aRootNodes: TLinkedList<TGraphNode>; aNode: TGraphNode);
    procedure changeNodeData(aNode: TGraphNode; aData: TObject);
    function getElementNode(aElement: TObject): TGraphNode;
    procedure setElementNode(aElement: TObject; aNode: TGraphNode);

  public
    procedure makeDependencyNode(aElement: TObject; aData: TObject); overload;
    procedure makeDependencyNode(aElement: TObject); overload;
    procedure addDependency(aRootNodes: TLinkedList<TGraphNode>; aParentNode, aChildNode: TGraphNode); overload;
    procedure addDependency(aRootNodes: TLinkedList<TGraphNode>; aParentNode: TGraphNode; aChild: TObject); overload;
    procedure addDependency(aRootNodes: TLinkedList<TGraphNode>; aParent: TObject; aChildNode: TGraphNode); overload;
    procedure addDependency(aRootNodes: TLinkedList<TGraphNode>; aParent, aElement: TObject); overload;
    procedure removeDependency(aParentNode, aChildNode: TGraphNode); overload;
    procedure removeDependency(aRootNodes: TLinkedList<TGraphNode>; aParent, aChild: TObject); overload;
    procedure removeDependencyClearData(aRootNodes: TLinkedList<TGraphNode>; aParent, aChild: TObject); overload;
    procedure removePrevDependencies(aRootNodes: TLinkedList<TGraphNode>; aNode: TGraphNode);
    function hasDependency(aParent, aChild: TObject): Boolean;
  end;

implementation

uses
  SysUtils, rtti;

constructor TGraphNode.Create;
begin
  Parents := TLinkedList<TGraphNode>.Create();
  Children := TLinkedList<TGraphNode>.Create();
  Counter := 0;
end;

destructor TGraphNode.Destroy;
begin
  FreeAndNil(Parents);
  FreeAndNil(Children);
  inherited;
end;

{ TGraphItterator1 }

constructor TGraphIterator1.Create;
begin
  iterator := TLinkedList<(TLinkedListItem<TGraphNode>)>.Create();
end;

destructor TGraphIterator1.Destroy;
begin
  FreeAndNil(iterator);
  inherited;
end;

procedure TGraphIterator1.execute;
var
  current: TLinkedListItem<TLinkedListItem<TGraphNode>>;

  function getFirstLevelHolder(aNodeItem: TLinkedListItem<TGraphNode>): TLinkedListItem<TLinkedListItem<TGraphNode>>;
  begin
    if iterator.First = nil then
      Result := iterator.add(aNodeItem)
    else begin
      Result := iterator.First;
      Result.Data := Nodes.First;
    end;
  end;

  procedure goDown();
  begin
    if current.Next <> nil then begin
      current.Next.Data := current.Data.Data.Children.First;
      current := current.Next;
    end
    else begin
      current := iterator.add(current.Data.Data.Children.First);
    end;
  end;

  procedure processNodes();
  var
    node: TGraphNode;
  begin
    goDown();
    while current.Data <> nil do begin
      node := current.Data.Data;
      Inc(node.Counter);
      if (node.Counter >= node.Parents.Count) then begin
        fOnIterate(node);
        node.Counter := 0;
        if node.Children.First <> nil then begin
          goDown();
          Continue;
        end;
      end;

      current.Data := current.Data.Next;
      while current.Data = nil do begin
        current := current.Prev;
        if current.Prev = nil then
          Exit;
        current.Data := current.Data.Next;
      end;
    end;

  end;

begin
  if not Assigned(fOnIterate) then
    Exit;

  current := getFirstLevelHolder(Nodes.First);

  while current.Data <> nil do begin
    fOnIterate(current.Data.Data);
    current.Data.Data.Counter := 0;
    processNodes;
    current.Data := current.Data.Next;
  end;
end;

procedure TGraphUtils.addRootNode(aRootNodes: TLinkedList<TGraphNode>; aNode: TGraphNode);
begin
  aRootNodes.Add(aNode);

  Subject := aRootNodes;
  PropertyName := 'addRootNode';
  self.notify(nil, aNode);
end;

procedure TGraphUtils.changeNodeData(aNode: TGraphNode; aData: TObject);
begin
  Subject := aNode;
  PropertyName := 'BeforeChangeNodeData';
  notify(aNode.Data3, aData);

  aNode.Data3 := aData;
end;

procedure TGraphUtils.doElementRelationChange(aElement: TObject; aNode: TGraphNode);
var
  oldValue: TObject;
begin
  oldValue := getElementNode(aElement);

  setElementNode(aElement, aNode);

  Subject := aElement;
  PropertyName := 'RelationChange';
  self.notify(oldValue, aNode);
end;

procedure TGraphUtils.makeDependencyNode(aElement: TObject);
var
  vNode: TGraphNode;
begin
  vNode := getElementNode(aElement);
  if vNode <> nil then
    Exit;

  vNode := TGraphNode.Create;
  vNode.Item := aElement;
  vNode.Data3 := nil;
  doElementRelationChange(aElement, vNode);
end;

procedure TGraphUtils.makeDependencyNode(aElement: TObject; aData: TObject);
var
  vNode: TGraphNode;
begin
  vNode := getElementNode(aElement);
  if vNode = nil then begin
    vNode := TGraphNode.Create;
    vNode.Item := aElement;
    vNode.Data3 := aData;
    doElementRelationChange(aElement, vNode);
  end
  else
    changeNodeData(vNode, aData);
end;

procedure TGraphUtils.addDependency(aRootNodes: TLinkedList<TGraphNode>; aParentNode, aChildNode: TGraphNode);
begin
  if (aChildNode.Parents.First = nil) then begin
    removeRootNode(aRootNodes, aChildNode);
  end;

  aParentNode.Children.Add(aChildNode);
  aChildNode.Parents.Add(aParentNode);

  Subject := Self;
  PropertyName := N_ADD_DEPENDENCY;
  notify(aParentNode, aChildNode);
end;

procedure TGraphUtils.addDependency(aRootNodes: TLinkedList<TGraphNode>; aParent, aElement: TObject);
var
  vParentNode: TGraphNode;
  vChildNode: TGraphNode;
begin
  vParentNode := getElementNode(aParent);
  if vParentNode = nil then begin
    vParentNode := TGraphNode.Create;
    vParentNode.Item := aParent;
    vParentNode.Data3 := nil;
    doElementRelationChange(aParent, vParentNode);
    addRootNode(aRootNodes, vParentNode);
  end;
  vChildNode := getElementNode(aElement);
  addDependency(aRootNodes, vParentNode, vChildNode);
end;

procedure TGraphUtils.addDependency(aRootNodes: TLinkedList<TGraphNode>; aParentNode: TGraphNode; aChild: TObject);
var
  vChildNode: TGraphNode;
begin
  vChildNode := getElementNode(aChild);
  addDependency(aRootNodes, aParentNode, vChildNode);
end;

procedure TGraphUtils.addDependency(aRootNodes: TLinkedList<TGraphNode>; aParent: TObject; aChildNode: TGraphNode);
var
  vParentNode: TGraphNode;
begin
  vParentNode := getElementNode(aParent);
  if vParentNode = nil then begin
    vParentNode := TGraphNode.Create;
    vParentNode.Item := aParent;
    vParentNode.Data3 := nil;
    doElementRelationChange(aParent, vParentNode);
    addRootNode(aRootNodes, vParentNode);
  end;
  addDependency(aRootNodes, vParentNode, aChildNode);
end;

procedure TGraphUtils.removeDependency(aRootNodes: TLinkedList<TGraphNode>; aParent, aChild: TObject);
var
  vParentRelation: TGraphNode;
  vChildRelation: TGraphNode;
begin
  vParentRelation := getElementNode(aParent);
  vChildRelation := getElementNode(aChild);

  if (vParentRelation = nil) or (vChildRelation = nil) then // Notch has been corrupted and during Delete came here with NIL
    exit;

  removeDependency(vParentRelation, vChildRelation);

  if vChildRelation.Parents.First = nil then begin
    if vChildRelation.Children.First = nil then begin
      doElementRelationChange(aChild, nil);
    end
    else begin
      addRootNode(aRootNodes, vChildRelation);
    end;
  end;

  if (vParentRelation.Parents.First = nil) then begin
    if vParentRelation.Children.First = nil then begin
      doElementRelationChange(aParent, nil);
      removeRootNode(aRootNodes, vParentRelation);
    end;
  end;
end;

procedure TGraphUtils.removeDependencyClearData(aRootNodes: TLinkedList<TGraphNode>; aParent, aChild: TObject);
var
  vParentRelation: TGraphNode;
  vChildRelation: TGraphNode;
begin
  vParentRelation := getElementNode(aParent);
  vChildRelation := getElementNode(aChild);

  if (vParentRelation = nil) or (vChildRelation = nil) then // Notch has been corrupted and during Delete came here with NIL
    exit;

  changeNodeData(vChildRelation, nil);
  removeDependency(vParentRelation, vChildRelation);

  if vChildRelation.Parents.First = nil then begin
    if vChildRelation.Children.First = nil then begin
      doElementRelationChange(aChild, nil);
    end
    else begin
      addRootNode(aRootNodes, vChildRelation);
    end;
  end;

  if (vParentRelation.Parents.First = nil) then begin
    if vParentRelation.Children.First = nil then begin
      doElementRelationChange(aParent, nil);
      removeRootNode(aRootNodes, vParentRelation);
    end;
  end;
end;

procedure TGraphUtils.removeDependency(aParentNode, aChildNode: TGraphNode);
begin
  aParentNode.Children.remove(aChildNode);
  aChildNode.Parents.remove(aParentNode);

  Subject := Self;
  PropertyName := 'RemoveDependency';
  notify(aParentNode, aChildNode);
end;

procedure TGraphUtils.removePrevDependencies(aRootNodes: TLinkedList<TGraphNode>; aNode: TGraphNode);
begin
  while aNode.Parents.First <> nil do begin
    removeDependency(aRootNodes, aNode.Parents.First.Data.Item, aNode.Item);
  end;
end;

procedure TGraphUtils.removeRootNode(aRootNodes: TLinkedList<TGraphNode>; aNode: TGraphNode);
var
  node: TLinkedListItem<TGraphNode>;
begin
  node := aRootNodes.findNode(aNode);
  if node <> nil then begin
    aRootNodes.remove(node);

    Subject := aRootNodes;
    PropertyName := 'removeRootNode';
    notify(aNode, nil);
  end;
end;

function TGraphUtils.getElementNode(aElement: TObject): TGraphNode;
var
  rttiType: TRttiType;
  context: TRTTIContext;
  prop: TRttiProperty;
begin
  context := TRTTIContext.Create;
  rttiType := context.GetType(aElement.ClassType);
  prop := rttiType.GetProperty('Relation');

  if prop = nil then
    raise Exception.Create('TGraphUtils: Missing property - Relation in ' + aElement.ClassName);

  Result := TGraphNode(prop.GetValue(aElement).AsObject);
  context.Free;
end;

function TGraphUtils.hasDependency(aParent, aChild: TObject): Boolean;
var
  vParentNode: TGraphNode;
  vChildNode: TGraphNode;
begin
  Result := False;
  vParentNode := getElementNode(aParent);
  if vParentNode = nil then
    Exit;

  vChildNode := getElementNode(aChild);
  if vChildNode = nil then
    Exit;

  Result := (vParentNode.Children.findNode(vChildNode) <> nil) and
            (vChildNode.Parents.findNode(vParentNode) <> nil);
end;

procedure TGraphUtils.setElementNode(aElement: TObject; aNode: TGraphNode);
var
  rttiType: TRttiType;
  context: TRTTIContext;
  prop: TRttiProperty;
begin
  context := TRTTIContext.Create;
  rttiType := context.GetType(aElement.ClassType);
  prop := rttiType.GetProperty('Relation');
  prop.SetValue(aElement, aNode);
  context.Free;
end;

end.
