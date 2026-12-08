-- Original zone itinerary. Quest progress and client markers take precedence over reference spawns.
local G={}
ForeverCompanionWalkthrough=G
local chapters={
 {1429,1,11,'A','Elwynn Forest','Start at Northshire Abbey, then use Goldshire as your hub. Finish the mine and farm objectives near each other before crossing to Eastvale.'},
 {1426,1,11,'A','Dun Morogh','Work outward from Coldridge Valley. At Kharanos, collect the nearby hunting and cave quests together before heading east to Loch Modan.'},
 {1438,1,11,'A','Teldrassil','Finish the Shadowglen loop, then bind in Dolanaar. Pick up the next errands before crossing the island toward Darnassus.'},
 {1411,1,12,'H','Durotar','Clear Valley of Trials, then collect the Senjin and Razor Hill quests. Finish coastal objectives together before turning north.'},
 {1412,1,12,'H','Mulgore','Begin on Red Cloud Mesa. Move your hearth to Bloodhoof Village and clear the nearby hunting grounds before the northern camps.'},
 {1420,1,12,'H','Tirisfal Glades','Work out from Deathknell to Brill. Pair the farm and mill objectives, then use the road west toward Silverpine.'},
 {2521,1,14,'B','Zephras Isle','Follow your faction introduction first. Keep delivery chains together and take the offered travel handoff when your starting settlement sends you onward.'},
 {1436,10,20,'A','Westfall','Start with the farm quests on the Elwynn road. Unlock Sentinel Hill, then clear a Defias camp and its nearby harvest fields on the same trip.'},
 {1432,10,20,'A','Loch Modan','Use Thelsamar as the return hub. Work the western road and trogg camps together, then check the eastern lodge before leaving the loch.'},
 {1439,10,21,'A','Darkshore','Bind at Auberdine. Take one coastal loop north and a separate loop south so you return with several completed quests each time.'},
 {1413,10,25,'H','The Barrens','Collect the Crossroads flight path. Work the nearby savannah before visiting Ratchet, then move your base to Camp Taurajo for the southern objectives.'},
 {1421,10,21,'H','Silverpine Forest','Collect the Sepulcher flight path. Finish the nearby farms and woods before moving south. Leave elite or dungeon work for a group.'},
 {1433,16,26,'A','Redridge Mountains','Use Lakeshire for supplies and turn-ins. Work the southern road before tackling the tougher gnoll and Blackrock camps.'},
 {1437,20,32,'A','Wetlands','Start at Menethil Harbor. Batch the road and marsh errands before riding toward Dun Modr or the excavation site.'},
 {1442,15,29,'B','Stonetalon Mountains','Use Sun Rock Retreat or Stonetalon Peak for your faction. Finish one road or valley at a time.'},
 {1431,20,32,'A','Duskwood','Begin in Darkshire. Group eastern objectives first, then collect the Raven Hill and cemetery errands for a single western circuit.'},
 {1440,20,30,'B','Ashenvale','Alliance can stage at Astranaar and Horde at Splintertree Post. Keep the eastern and western objectives in separate trips.'},
 {1424,20,32,'B','Hillsbrad Foothills','Use Southshore or Tarren Mill for your faction. Collect nearby objectives before crossing the farms. Check elite labels before entering a keep.'},
 {1441,25,35,'B','Thousand Needles','Horde can begin around Freewind Post. On the Shimmering Flats, collect the raceway quests together before hunting around the outer rim.'},
 {1434,30,45,'B','Stranglethorn Vale','Start with the northern hunting camp and your faction camp. Combine the hunts by terrain. Save Booty Bay and the southern coast for a later pass.'},
 {1443,30,39,'B','Desolace','Use Nijel’s Point or Shadowprey Village for supplies. Check centaur faction requirements before choosing a camp to fight.'},
 {1417,30,40,'B','Arathi Highlands','Visit Refuge Pointe or Hammerfall. Pair nearby farm objectives and keep Stromgarde group work separate. Alliance can move to Farholde Keep at 36.'},
 {2548,36,44,'B','Riverglades','Alliance: reach level 36, then speak with Demar Brant at Farholde Keep. Wheeler’s Grange is your first western stop. Horde: check the available quests at Rog’mar before circling the river.'},
 {1445,35,45,'B','Dustwallow Marsh','Start at Theramore or Brackenwall Village. Pick up the local investigations before entering the marsh. Return by the road when your swamp objectives are ready.'},
 {1446,40,51,'B','Tanaris','Take the Gadgetzan flight path and collect the town quests. Combine the Wastewander objectives, then make a separate coastal trip for the pirate camps.'},
 {1444,40,51,'B','Feralas','Start at your faction hub. Finish one side of the zone at a time. Check the coast and island travel before committing to a long return journey.'},
 {1425,40,51,'B','The Hinterlands','Unlock Aerie Peak or Revantusk Village. Bundle the troll camps by location. Check the group requirement before climbing Jintha’Alor.'},
 {1427,45,52,'B','Searing Gorge','Use Thorium Point. Take the outdoor task bundle, then clear one edge of the Cauldron before returning.'},
 {1419,46,56,'B','Blasted Lands','Collect the northern beast-part requests together. Check the required drops before selling animal parts, then turn them in as a batch.'},
 {1449,48,56,'B',"Un'Goro Crater",'Visit Marshal’s Refuge and take the flight path. Collect the overlapping wildlife, crystal and expedition objectives before making a circuit of the crater.'},
 {1448,48,57,'B','Felwood','Collect faction quests in the south, then push north in stages. Check the next handoff before leaving the road for a corrupted camp.'},
 {1422,50,60,'B','Western Plaguelands','Start at Chillwind Camp or the Bulwark. Work through the cauldron farms in chain order and return for the next handoff before riding farther east.'},
 {1428,50,60,'B','Burning Steppes','Start from your faction outpost. Clear open-world Blackrock camps while you travel and separate Blackrock Mountain dungeon objectives from solo work.'},
 {1452,53,60,'B','Winterspring','Use Everlook as the hub. Combine nearby yeti and wildlife objectives. Check escort and elite requirements before heading into the outer valleys.'},
 {1423,54,60,'B','Eastern Plaguelands','Collect the western hunting quests and unlock Light’s Hope Chapel. Work one plaguewood or tower cluster at a time rather than crossing the zone for each kill.'},
 {1451,55,60,'B','Silithus','Unlock Cenarion Hold. Complete the outdoor insect and scouting quests before considering hive elites. At 60, finish any remaining chains you want for rewards.'},
 {2482,56,60,'B','Mount Hyjal','Enter through Darkwhisper Gorge south of Everlook. Take the Tainted Foothills flight path, then follow the local quest chains toward the Summit of Eternity.'},
}
G.chapters=chapters
local byMap,records,byID={},{},{}
for _,c in ipairs(chapters) do byMap[c[1]]=c;records[c[1]]={} end
for _,r in ipairs(ForeverCompanionWalkthroughRecords) do
 local list=records[r[6][2]]
 byID[r[1]]=r
 if list then list[#list+1]=r end
 local chapterList=records[r.chapter]
 if chapterList and chapterList~=list then chapterList[#chapterList+1]=r end
end
local function call(fn,...)
 if type(fn)=='function' then local ok,a,b,c=pcall(fn,...);if ok and not (issecretvalue and issecretvalue(a)) then return a,b,c end end
end
local modes={solo='Easy Solo',assisted='Assisted',speed='Maximum Speed'}
local function cfg()
 ForeverCompanionDB=ForeverCompanionDB or {}
 ForeverCompanionDB.walkthrough=ForeverCompanionDB.walkthrough or {skip={}}
 local saved=ForeverCompanionDB.walkthrough
 saved.skip=type(saved.skip)=='table' and saved.skip or {}
 saved.mode=modes[saved.mode] and saved.mode or 'solo'
 return saved
end
local function allowed(c,side) return c and (c[4]=='B' or c[4]==side:sub(1,1)) end
local starts={Human=1429,Dwarf=1426,Gnome=1426,NightElf=1438,Orc=1411,Troll=1411,Tauren=1412,Scourge=1420}
local earlyHub={Dwarf=1432,Gnome=1432,NightElf=1439,Scourge=1421}
local riverOrder={
 Alliance={94613,94614,94617,94999,95156,94877,95561,95913,95961,95988,95957,95975},
 Horde={93787},
}
local riverTips={
 Alliance={
  {36,"Farholde > Wheeler's Grange. Start with Demar's horse investigation and batch Benjy's river and coyote objectives. Do the Meadowsbrook delivery if you're heading west."},
  {40,"Farholde > Sunnyglade. Collect the keep's objectives together. When Tessa sends you to Powderfuse Port, do the innkeeper errands on that trip."},
  {43,"Finish open Farholde, Sunnyglade and port chains. Continue in Tanaris if the remaining work stalls or needs a group."},
 },
 Horde={
  {36,"Rog'mar > river camps. Start with Krom'rosh around 59.4, 45.6. Pick up nearby quests before leaving the hub."},
  {40,"Finish the nearby river objectives before heading north to Bolder'ok. Keep Powderfuse Port errands together for one eastbound trip."},
  {43,"Finish open Rog'mar and Bolder'ok chains. Use Powderfuse Port for coastal errands or continue at Gadgetzan if a chain stalls."},
 },
}
local delivery={[469]=true,[94613]=true,[94999]=true,[95059]=true,[95961]=true,[95957]=true,[8285]=true,[91770]=true}
-- First hub in each level band, followed by alternates for exhausted quest logs.
local routes={
 Alliance={{16,1436,1432,1439},{20,1433,1439,1436,1432},{25,1431,1437,1433,1440},
  {30,1431,1437,1440},{36,1417,1434,1443,1445},{44,2548,1417,1434,1445},
  {49,1446,1444,1425,1427},{53,1449,1448,1427,1419},{56,1422,1448,1449,1428,1452},
  {58,1422,1452,1423,1451,2482},{61,2482,1452,1451,1423,1428,1422}},
 Horde={{17,1413,1421},{22,1413,1442,1421},{27,1442,1440,1424,1413},{32,1441,1440,1424},
  {36,1434,1443,1417,1445},{44,2548,1434,1445,1443},
  {49,1446,1444,1425,1427},{53,1449,1448,1427,1419},{56,1422,1448,1449,1428,1452},
  {58,1422,1452,1423,1451,2482},{61,2482,1452,1451,1423,1428,1422}},
}
function G.Route(level,side,race)
 local result={}
 if level<11 or (level<=12 and race and race:lower():find('skyborne',1,true)) then
  result[1]=byMap[starts[race] or (race and race:lower():find('skyborne',1,true) and 2521) or (side=='Horde' and 1411 or 1429)]
 end
 local hub=earlyHub[race]
 if level>=10 and level<20 and allowed(byMap[hub],side) then result[#result+1]=byMap[hub] else hub=nil end
 local route=routes[side] or routes.Alliance
 for _,band in ipairs(route) do
  if level<band[1] then
   for i=2,#band do
    local ch=byMap[band[i]]
    if ch[1]~=hub and level>=ch[2] and level<=ch[3] then result[#result+1]=ch end
   end
   break
  end
 end
 return result
end
function G.ChapterTip(chapter,side,level)
 if chapter[1]~=2548 then return chapter[6] end
 local phases=riverTips[side] or riverTips.Alliance
 for i=#phases,1,-1 do if level>=phases[i][1] then return phases[i][2] end end
 return 'Return at level 36. Finish nearby quests before travelling to '..(side=='Horde' and "Rog'mar." or 'Farholde Keep.')
end
function G.Chapter(level,map,side,race,chosen)
 if allowed(byMap[chosen],side) then return byMap[chosen] end
 if map==2548 and level<36 then return byMap[2548] end
 if side=='Alliance' and level==36 and map==1417 then return byMap[2548] end
 local here=byMap[map]
 if allowed(here,side) and level>=here[2] and level<=here[3] then return here end
 return G.Route(level,side,race)[1] or byMap[1423]
end
local function point(p)
 if p then return {label=p[1],map=p[2],x=p[3]/100,y=p[4]/100,source='Walkthrough reference'} end
end
local function place(t)
 if not t then return 'Check the quest log for the destination.' end
 return ('%s  |  %s  %.1f, %.1f'):format(t.label or 'Map marker',byMap[t.map] and byMap[t.map][5] or 'Map',t.x*100,t.y*100)
end
function G.IsReferenceTurnIn(quest,marker)
 local r=byID[quest.id]
 local target=r and point(r[7])
 return quest.complete==true and marker.kind=='turn-in' and target
  and marker.map==target.map and marker.x==target.x and marker.y==target.y
end
local function raceMatches(mask,bit)
 return mask==0 or (bit and bit>0 and math.floor(mask/bit)%2==1)
end
local function eligible(r,ctx,done)
 if r[12] and ctx.class~=r[12] then return false end
 if r.side and ctx.side~=r.side then return false end
 if r[4]>ctx.level or r[3]>ctx.level+3 or not raceMatches(r[5],ctx.bit) then return false end
 for _,id in ipairs(r[9]) do if done(id)~=true then return false end end
 if #r[10]>0 then
  for _,id in ipairs(r[10]) do if done(id)==true then return true end end
  return false
 end
 return true
end
-- Suggested first stops from the existing route records, indexed by zone.
local entryQuests={
 [1429]={2158,62},[1426]={2160,400},[1438]={2159,2438},
 [1411]={2161,823},[1412]={748,745},[1420]={367,404},
 [2521]={92460},[1436]={36,12},[1432]={416,418},[1439]={3524},
 [1413]={844,871,6548},[1421]={421,6321},[1433]={116,125},[1437]={469},[1427]={7723},
 [1431]={226,245},[1440]={991,6442},[1424]={494,496},
 [1441]={4542,4821},[1434]={583},[1443]={1437,1367,1368},
 [1417]={681,655},[2548]={94613,93787},[1445]={1220,1201},
 [1446]={1690,1707},[1444]={2866,2975},[1425]={2988,7828},
 [1419]={2581,2583},[1449]={3881,3883},[1448]={8460},
 [1422]={5092},[1428]={4182,3823},[1452]={3783},
 [1423]={5542},[1451]={8277,8280,8284},[2482]={91754,91755,92015},
}
function G.ZoneStarts(map,ctx)
 local ids=entryQuests[map]
 local result={}
 if not ids or not allowed(byMap[map],ctx.side) then return result end
 local selected={}
 for _,id in ipairs(ids) do selected[id]=true end
 local active={}
 for _,quest in ipairs(ctx.active or {}) do active[quest.id]=true end
 for _,r in ipairs(records[map]) do
  local id=r[1]
  if selected[id] and not active[id] and ctx.completed(id)==false and eligible(r,ctx,ctx.completed) then
   local target=point(r[6])
   target.kind='pickup'
   result[#result+1]={quest={id=id,title=r[2],level=r[3]},target=target,pickup=true,reference=true,zoneStart=true}
  end
 end
 return result
end
local function playerIdentity()
 local level=call(UnitLevel,'player')
 local side=call(UnitFactionGroup,'player')
 local _,class=call(UnitClass,'player')
 local _,race,id=call(UnitRace,'player')
 local bit=type(id)=='number' and id>=1 and id<=53 and 2^(id-1)
 if race and race:lower():find('skyborne') then bit=side=='Horde' and 8589934592 or 4294967296 end
 local provider=ForeverCompanionQuestLocations
 local db=provider and provider.Provider()
 if db and db.Enum and db.Enum.raceMaskById then bit=db.Enum.raceMaskById[id] or bit end
 return {class=class,level=level,side=side or '',race=race,bit=bit,
  completed=function(questID) return C_QuestLog and call(C_QuestLog.IsQuestFlaggedCompleted,questID) end}
end
function G.MapStarts(map,quests)
 local ctx=playerIdentity()
 if type(ctx.level)~='number' then return {} end
 ctx.active=quests
 return G.ZoneStarts(map,ctx)
end
-- Match the instruction to the objective the arrow actually points at.
local function activeStep(q,r,ctx)
 local targets=ctx.targets and ctx.targets(q)
 local fallback
 if targets then
  for _,target in ipairs(targets) do
   if not target.reference and not target.objectiveIndex and not target.kind then fallback=target;break end
  end
 elseif ctx.location then
  fallback=ctx.location(q)
 end
 if q.complete then
  for _,t in ipairs(targets or {}) do if t.kind=='turn-in' and t.map==ctx.map then return t end end
  for _,t in ipairs(targets or {}) do if t.kind=='turn-in' then return t end end
  if fallback and fallback.kind=='turn-in' then return fallback end
  if r then
   local target=point(r[7]);target.kind='turn-in';return target
  end
  if fallback and not fallback.reference and not fallback.objectiveIndex and not fallback.kind then return fallback end
  return
 end
 local best,bestDistance
 for _,target in ipairs(targets or {}) do
  local index=target.objectiveIndex
  local state=index and q.objectiveStates and q.objectiveStates[index]
  if state and state.known and not state.done and q.objectives and q.objectives[index] then
   local distance=math.huge
   if target.map==ctx.map and ctx.x and ctx.y then distance=(target.x-ctx.x)^2+(target.y-ctx.y)^2 end
   if not best or distance<bestDistance then best,bestDistance=target,distance end
  end
 end
 if best then return best,q.objectives[best.objectiveIndex] end
 if fallback and not fallback.objectiveIndex and fallback.kind~='pickup' and fallback.kind~='turn-in'
  and (not ctx.targets or not fallback.reference) then return fallback end
 if r then
  for i,line in ipairs(q.objectives or {}) do
   local state=q.objectiveStates and q.objectiveStates[i]
   if not state or not (state.known and state.done) then
    for _,o in ipairs(r[8]) do
     if line:lower():find(o[2]:lower(),1,true) then
      local target=point({o[2],o[3],o[4],o[5]});target.objectiveIndex=i
      return target,line
     end
    end
   end
  end
  if delivery[q.id] then return point(r[7]) end
 end
end
local function risk(q,r)
 if (q and (q.isDungeon or type(q.groupSize)=='number' and q.groupSize>1)) or (r and r.risk=='group') then return 'group' end
 return r and r.risk
end
function G.Build(chapter,ctx)
 local result,seen,reference,known,active={},{},{},{},{}
 if chapter[1]==2548 and ctx.level<36 then return result end
 local order={}
 for i,id in ipairs(chapter[1]==2548 and riverOrder[ctx.side or 'Alliance'] or {}) do order[id]=i end
 local function done(id)
  if known[id]==nil then local v=ctx.completed(id);known[id]=type(v)=='boolean' and (v and 1 or 0) or -1 end
  if known[id]>=0 then return known[id]==1 end
 end
 for _,r in ipairs(records[chapter[1]] or {}) do reference[r[1]]=r end
 local function add(id,title,action,detail,target,rank,level,q)
  if (ctx.skip or {})[id] then return end
  if ctx.logFull and rank>=3 then return end
  local difficulty=risk(q,byID[id])
  if rank>1 and ctx.mode and ctx.mode~='assisted' and difficulty=='group' then return end
  if rank>=3 and ctx.mode=='solo' and level and level>ctx.level+1 and not order[id] then return end
  local distance=math.huge
  if ctx.x and ctx.y and target and target.map==ctx.map then distance=(target.x-ctx.x)^2+(target.y-ctx.y)^2 end
  local index=seen[id]
  if index then
   local previous=result[index]
   -- Preserve live objectives and native offers; among equally reliable pickups choose the nearest.
   if previous.rank<rank or (previous.rank==rank and (action~='Pick up' or previous.distance<=distance)) then return end
  else
   index=#result+1;seen[id]=index
  end
  result[index]={id=id,title=title,action=action,detail=detail,target=target,rank=rank,level=level or ctx.level,distance=distance,difficulty=difficulty}
 end
 for _,q in ipairs(ctx.active) do
  if type(q.id)=='number' and q.id>0 then
   active[q.id]=true
   local r=byID[q.id]
   local inChapter=reference[q.id] or q.zone==chapter[5]
   if inChapter or ctx.includeLocal or ctx.includeAll then
    local target,detail=activeStep(q,r,ctx)
    if inChapter or ctx.includeAll or (target and target.map==ctx.map) then
     detail=detail or ForeverCompanionLevelingPlan.NextStep(q)
     if not q.complete and r and r[11] then detail=detail..'\n'..r[11] end
     add(q.id,q.title,q.complete and 'Turn in' or 'Objective',detail,target,q.complete and 1 or 2,q.level or (r and r[3]),q)
    end
   end
  end
 end
 for _,entry in ipairs(ctx.pickups) do
  local q,t=entry.quest,entry.target
  local r=reference[q.id]
  if not active[q.id] and (not ctx.onQuest or not ctx.onQuest(q.id)) and (not r or eligible(r,ctx,done)) and t and t.map==chapter[1] and done(q.id)~=true and (not q.level or q.level<=ctx.level+3) then
   add(q.id,q.title,'Pick up',('Speak with '..(t.label or (r and r[6][1]) or 'the marked quest giver')..'.')..(r and r[11] and ('\n'..r[11]) or ''),t,entry.reference and 4 or 3,q.level or (r and r[3]),q)
  end
 end
 for _,r in ipairs(records[chapter[1]] or {}) do
   if (not ctx.catalogReady or r.reviewed) and not active[r[1]] and done(r[1])==false and eligible(r,ctx,done)
    and (not ctx.onQuest or not ctx.onQuest(r[1])) then
    local tip=r[11] or ('Look for '..r[6][1]..'. Turn-in contact: '..r[7][1]..'.')
    if not r[11] and r[8][1] then tip=tip..'\nObjective area: '..r[8][1][2]..' near '..r[8][1][4]..', '..r[8][1][5]..'.' end
    add(r[1],r[2],'Check pickup',tip..'\nReference location. Confirm the offer with the giver.',point(r[6]),5,r[3])
   end
 end
 -- Rank confirmed steps on the player's map before a long return trip.
 -- Cells are only a neighborhood lookup; compare the actual coordinates.
 local cells={}
 local function key(x,y) return x..':'..y end
 for _,step in ipairs(result) do
  local t=step.target
  step.speedTier=3
  if step.rank==1 and ctx.rewardXP then
   local xp=ctx.rewardXP(step.id)
   if type(xp)=='number' and xp>0 and xp<math.huge then step.rewardXP=xp end
  end
  if t and t.map==ctx.map and type(ctx.x)=='number' and type(ctx.y)=='number' and step.rank<=4 then
   local dx,dy=t.x-ctx.x,t.y-ctx.y
   step.travel=math.sqrt(dx*dx+dy*dy)
   step.speedTier=step.travel<=.035 and 0 or (step.travel<=.12 and 1 or 2)
   local cell=key(math.floor(t.x/.035),math.floor(t.y/.035))
   cells[cell]=cells[cell] or {};table.insert(cells[cell],step)
  end
 end
 for _,step in ipairs(result) do
  if step.travel then
   local t=step.target;local cx,cy=math.floor(t.x/.035),math.floor(t.y/.035)
   local count=0
   local hubXP=step.rewardXP or 0
   for x=cx-1,cx+1 do for y=cy-1,cy+1 do
    for _,other in ipairs(cells[key(x,y)] or {}) do
     local dx,dy=other.target.x-t.x,other.target.y-t.y
     if other~=step and dx*dx+dy*dy<=.035*.035 then
      count=count+1
      if step.rank==1 and dx*dx+dy*dy<=.01*.01 then hubXP=hubXP+(other.rewardXP or 0) end
     end
    end
   end end
   if step.rank==1 and hubXP>0 then
    step.hubXP=hubXP
    step.ding=ctx.remainingXP and hubXP>=ctx.remainingXP and step.speedTier<=1 or false
   end
   step.neighbors=count
   step.cost=step.travel/(1+.22*math.min(count,4))
  end
 end
 table.sort(result,function(a,b)
  if ctx.focus and (a.id==ctx.focus)~=(b.id==ctx.focus) then return a.id==ctx.focus end
  if (a.ding==true)~=(b.ding==true) then return a.ding==true end
  if ctx.follow and (a.target~=nil)~=(b.target~=nil) then return a.target~=nil end
  if ctx.mode=='solo' then
   local harderA,harderB=not order[a.id] and a.level>ctx.level,not order[b.id] and b.level>ctx.level
   if harderA~=harderB then return not harderA end
  end
  if a.speedTier~=b.speedTier then return a.speedTier<b.speedTier end
  if ctx.mode=='speed' then
   if (a.difficulty=='slow')~=(b.difficulty=='slow') then return a.difficulty~='slow' end
   if a.rank~=b.rank then return a.rank<b.rank end
  end
  if a.speedTier==0 and a.rank~=b.rank then return a.rank<b.rank end
  if (a.cost or math.huge)~=(b.cost or math.huge) then return (a.cost or math.huge)<(b.cost or math.huge) end
  if a.rank~=b.rank then return a.rank<b.rank end
  if order[a.id]~=order[b.id] then return (order[a.id] or math.huge)<(order[b.id] or math.huge) end
  local al,bl=math.abs(a.level-ctx.level),math.abs(b.level-ctx.level)
  if (a.distance<.0025)~=(b.distance<.0025) then return a.distance<.0025 end
  if al~=bl then return al<bl end
  if a.distance~=b.distance then return a.distance<b.distance end
  return a.id<b.id
 end)
 return result
end
local frame,chapterText,chapterTip,currentTitle,currentBody,nextText,status
local chapterPanel,objectivePanel,actionText,targetText,progressText,progressBar
local accent={.94,.74,.42};local muted={.68,.76,.80}
local actionColors={['Pick up']={.94,.74,.42},['Check pickup']={.88,.74,.55},['Objective']={.46,.86,.80},['Turn in']={.68,.88,.49}}
local chapterButton,followButton,locateButton,skipButton,backButton,pageText,compactButton,detailsButton,prevButton,nextButton,modeButton
local rows,current,page={},nil,1
local following,lastSignature,lastOwner=false,nil,nil
local heldQuest,heldAction
local function currentMap() return C_Map and call(C_Map.GetBestMapForUnit,'player') end
local function chapterContext(ch,ctx)
 local w=ForeverCompanionQuestWaypoints
 ctx.pickups=w.MapPickups(ch[1],ctx.active,true) or {}
 local indexed=ForeverCompanionAvailableQuests.Status(ch[1])
 ctx.catalogReady=indexed.initialized and indexed.quests>0 and indexed.completion
end
local function context()
 local ctx=playerIdentity()
 local level=ctx.level or 1
 local map=currentMap()
 local ch=G.Chapter(level,map,ctx.side,ctx.race,cfg().chapter)
 local planner=ForeverCompanionQuestPlanner
 local live=planner.IsSupported() and planner.GetLive() or {}
 local pos=C_Map and map and call(C_Map.GetPlayerMapPosition,map,'player')
 local x,y;if pos then x,y=call(pos.GetXY,pos) end
 local w=ForeverCompanionQuestWaypoints
 ctx.level,ctx.map,ctx.x,ctx.y=level,map,x,y
 ctx.active,ctx.skip,ctx.focus=live,cfg().skip,cfg().manualFocus
 ctx.mode,ctx.follow=cfg().mode,following
 ctx.onQuest=function(id) return C_QuestLog and call(C_QuestLog.IsOnQuest,id)==true end
 ctx.includeLocal=not cfg().chapter
 ctx.location=w.Location
 if w.Targets then
  local cache={}
  ctx.targets=function(quest)
   if not cache[quest] then cache[quest]=w.Targets(quest) end
   return cache[quest]
  end
 end
 chapterContext(ch,ctx)
 local _,questCount=call(C_QuestLog and C_QuestLog.GetNumQuestLogEntries or GetNumQuestLogEntries)
 local limit=call(C_QuestLog and C_QuestLog.GetMaxNumQuestsCanAccept) or MAX_QUESTLOG_QUESTS
 if not (issecretvalue and issecretvalue(questCount)) and type(questCount)=='number' and type(limit)=='number' and limit>0 then ctx.logFull=questCount>=limit end
 local xp,maxXP=call(UnitXP,'player'),call(UnitXPMax,'player')
 if level<60 and type(xp)=='number' and type(maxXP)=='number' and xp>=0 and maxXP>xp then ctx.remainingXP=maxXP-xp end
 if level<60 and type(xp)=='number' and type(maxXP)=='number' and maxXP>0 then ctx.progress=math.max(0,math.min(1,xp/maxXP)) end
 ctx.rewardXP=function(id) return call(GetQuestLogRewardXP,id) end
 return ch,ctx
end
local function signature(step)
 if not step then return end
 local target=step.target
 return table.concat({step.id,step.action,target and target.map or '',target and target.x or '',target and target.y or '',
  target and target.objectiveIndex or ''},'/')
end
local function directions(step,showMap,owner)
 if not step or not step.target then return end
 local questID=(step.action=='Objective' or step.action=='Turn in') and step.id or nil
 return ForeverCompanionQuestWaypoints.Navigate(step.target,showMap==true,step.title,questID,owner)
end
local function label(parent,x,y,w,h,size)
 local t=ForeverCompanionInterface.Text(parent,size);t:SetPoint('TOPLEFT',x,-y)
 t:SetWidth(w);t:SetHeight(h);t:SetJustifyH('LEFT');t:SetJustifyV('TOP');t:SetWordWrap(true);return t
end
local function button(x,y,w,name,fn)
 local b=ForeverCompanionInterface.Button(frame);b:SetPoint('TOPLEFT',x,-y);b:SetSize(w,28)
 b:SetText(name);b:SetScript('OnClick',fn);return b
end
local function ownsTarget(active,owner)
 return active and owner and active.owner==owner
end
local function clearFollowTarget()
 if lastOwner then
  local active=ForeverCompanionQuestWaypoints.Active()
  if ownsTarget(active,lastOwner) then ForeverCompanionQuestWaypoints.Clear() end
 end
 lastOwner=nil;lastSignature=nil
end
local function stopFollowing()
 following=false;heldQuest=nil;clearFollowTarget()
end
function G.Refresh()
 if not frame or not frame:IsShown() then return end
 local ch,ctx=context()
 local steps=G.Build(ch,ctx)
 if #steps==0 and not cfg().chapter and not (ch[1]==2548 and ctx.level<36) then
  ctx.includeAll=true
  steps=G.Build(ch,ctx)
  ctx.includeAll=false
  if #steps==0 and not ctx.logFull and ctx.side~='' then
   for _,candidate in ipairs(G.Route(ctx.level,ctx.side,ctx.race)) do
    if candidate~=ch then
     chapterContext(candidate,ctx)
     steps=G.Build(candidate,ctx)
     if #steps>0 then ch=candidate;break end
    end
   end
  end
 end
 if following and heldQuest and not ctx.focus then
  for i,step in ipairs(steps) do
   if step.id==heldQuest and step.action==heldAction and step.target then table.insert(steps,1,table.remove(steps,i));break end
  end
 end
 G.steps=steps
 current=steps[1]
 if cfg().manualFocus and (not current or current.id~=cfg().manualFocus) then cfg().manualFocus=nil end
 chapterText:SetText(ch[5])
 modeButton:SetText(modes[ctx.mode])
 progressText:SetText(('Level %d   |   Chapter %d-%d'):format(ctx.level,ch[2],ch[3]))
 progressBar:SetValue(ctx.progress or 0)
 progressBar:SetShown(ctx.progress~=nil)
 chapterTip:SetText(ctx.logFull and 'Quest log full. Finish or turn in an active quest to free a slot.' or G.ChapterTip(ch,ctx.side,ctx.level))
 local gated=ch[1]==2548 and ctx.level<36
 local action=current and current.action
 local marker=current and current.target
 actionText:SetText(action and (action:upper()..(current.level>0 and ('   |   Quest level '..current.level) or '')..
  (current.difficulty=='group' and '   |   GROUP' or '')) or 'ROUTE STATUS')
 actionText:SetTextColor(unpack(actionColors[action] or accent))
 currentTitle:SetText(current and current.title or (gated and 'Reach level 36' or 'No available step'))
 local detail=current and current.detail
 if current and current.ding then detail=('Turn-ins here offer %d XP. You need %d XP for level %d.\n%s'):format(current.hubXP,ctx.remainingXP,ctx.level+1,detail) end
 currentBody:SetText(detail or (gated and G.ChapterTip(ch,ctx.side,ctx.level) or ctx.logFull and 'Check your quest log for a turn-in in another chapter.' or 'Choose another chapter, restore skipped quests, or switch mode to review other quests.'))
 targetText:SetText(marker and place(marker) or (current and 'Destination unavailable. See quest details.' or ''))
 local neighbors=current and current.neighbors or 0
 nextText:SetText(neighbors>0 and ('UP NEXT    |    %d nearby'):format(neighbors) or 'UP NEXT')
 local pages=math.max(1,math.ceil((#steps-1)/3));page=math.max(1,math.min(page,pages))
 for i,b in ipairs(rows) do
  local s=steps[(page-1)*3+i+1];b.step=s;b:SetShown(s~=nil and not cfg().compact)
  if s then
   b.action:SetText(s.action)
   b.action:SetTextColor(unpack(actionColors[s.action] or accent))
   b.title:SetText(s.title)
  end
 end
 local tracker=ForeverCompanionSessionProgress
 local session=tracker and tracker.Snapshot and tracker.Snapshot()
 local pace=session and not session.paused and session.rate and ('  |  '..math.floor(session.rate)..' XP/hr') or ''
 prevButton:SetEnabled(page>1);nextButton:SetEnabled(page<pages)
 pageText:SetText(#steps..' steps available  |  Page '..page..' of '..pages..pace)
 locateButton:SetEnabled(current and current.target~=nil or false);skipButton:SetEnabled(current~=nil)
 backButton:SetEnabled(next(cfg().skip)~=nil)
 followButton:SetText(following and 'Follow: on' or 'Follow: off')
 if following then
  local sig=signature(current)
  local w=ForeverCompanionQuestWaypoints
  local active=w.Active()
  if lastOwner and active and not ownsTarget(active,lastOwner) then
   cfg().follow=false;stopFollowing();followButton:SetText('Follow: off');status:SetText('Following paused because another destination was selected.')
  elseif sig~=lastSignature then
   if current and current.target and not call(InCombatLockdown) then
    local owner={}
    local msg=directions(current,false,owner);status:SetText(msg or '')
    if ownsTarget(w.Active(),owner) then
     lastOwner=owner;heldQuest=current.id;heldAction=current.action
    else
     clearFollowTarget();heldQuest=nil
    end
    lastSignature=sig
   elseif not current or not current.target then
    clearFollowTarget()
    heldQuest=nil
    lastSignature=sig
    status:SetText('Follow is waiting for a reported destination.')
   end
  end
 end
end
local function layout()
 local compact=cfg().compact==true
 local function move(widget,x,y)
  widget:ClearAllPoints();widget:SetPoint('TOPLEFT',x,-y)
 end
 local objectiveY=compact and 94 or 166
 local height=compact and 361 or 602
 frame:SetHeight(height)
 if ForeverCompanionInterface.FitPanel then ForeverCompanionInterface.FitPanel(frame,746,height) end
 move(objectivePanel,18,objectiveY)
 chapterPanel:SetHeight(compact and 60 or 132)
 move(progressBar,440,compact and 56 or 64)
 move(progressText,440,compact and 43 or 46)
 move(status,24,compact and 320 or 552)
 for i,b in ipairs({locateButton,followButton,skipButton,backButton,detailsButton}) do
  move(b,({26,165,299,401,553})[i],objectiveY+182)
 end
 for _,element in ipairs({chapterTip,nextText,prevButton,nextButton,pageText}) do element:SetShown(not compact) end
 compactButton:SetText(compact and 'Expand' or 'Compact')
end
local function choose(map)
 heldQuest=nil;cfg().chapter=map;cfg().manualFocus=nil;page=1;status:SetText('');G.Refresh()
end
local function menu(anchor)
 local U=ForeverCompanionInterface;local side=UnitFactionGroup('player') or ''
 local entries={{label='Automatic chapter for my character',action=function() choose(nil) end}}
 for _,range in ipairs({{1,9},{10,19},{20,29},{30,39},{40,49},{50,60}}) do
  local lo,hi=range[1],range[2]
  entries[#entries+1]={label='Chapters starting at '..lo..'–'..hi,action=function()
   local options={}
   for _,c in ipairs(chapters) do if allowed(c,side) and c[2]>=lo and c[2]<=hi then
    local map=c[1];options[#options+1]={label=c[5]..'  '..c[2]..'–'..c[3],action=function() choose(map) end}
   end end
   U.Menu(anchor,'Choose a zone',options,nil,270)
  end}
 end
 U.Menu(anchor,'1–60 chapters',entries,nil,260)
end
function G.Open()
 if not frame then
  local U=ForeverCompanionInterface
  frame=CreateFrame('Frame','ForeverCompanionWalkthroughFrame',UIParent,'BackdropTemplate')
  frame:SetSize(746,602);frame:SetPoint('CENTER');frame:SetFrameStrata('DIALOG');U.Surface(frame)
  U.PreparePanel(frame,'ForeverCompanionWalkthroughFrame',746,602);U.CloseButton(frame,function() frame:Hide() end)
  frame:SetScript('OnEvent',function() U.FitPanel(frame,746,frame:GetHeight()) end)
  local function card(x,y,width,height,color)
   local panel=CreateFrame('Frame',nil,frame,'BackdropTemplate')
   panel:SetSize(width,height)
   panel:SetPoint('TOPLEFT',x,-y)
   if panel.SetBackdrop then
    panel:SetBackdrop({bgFile='Interface\\Buttons\\WHITE8X8',edgeFile='Interface\\Buttons\\WHITE8X8',edgeSize=1})
    panel:SetBackdropColor(unpack(color))
    panel:SetBackdropBorderColor(.23,.33,.35,1)
   end
   return panel
  end
  local masthead=label(frame,18,6,710,22,12)
  masthead:SetText('|TInterface\\AddOns\\ForeverCompanion\\Media\\Crest:18:18:0:0|t  AZEROTH FIELD GUIDE')
  masthead:SetTextColor(unpack(accent))
  chapterPanel=card(18,29,710,135,{.055,.105,.12,1})
  local compass=label(chapterPanel,14,11,160,16,10)
  compass:SetText('CURRENT CHAPTER')
  compass:SetTextColor(unpack(accent))
  chapterText=label(chapterPanel,14,28,384,30,23)
  local _,class=call(UnitClass,'player')
  local classColor=class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
  if classColor then chapterText:SetTextColor(classColor.r,classColor.g,classColor.b) end
  chapterButton=button(622,45,90,'Chapters',menu)
  compactButton=button(537,45,79,'Compact',function() cfg().compact=not cfg().compact;layout();G.Refresh() end)
  modeButton=button(407,45,124,'Easy Solo',function(anchor)
   local entries={}
   for _,key in ipairs({'solo','assisted','speed'}) do
    local mode=key
    entries[#entries+1]={label=modes[mode],selected=cfg().mode==mode,action=function()
     cfg().mode=mode;cfg().manualFocus=nil;heldQuest=nil;page=1;G.Refresh()
    end}
   end
   U.Menu(anchor,'Leveling mode',entries)
  end)
  progressText=label(chapterPanel,440,45,248,16,11)
  progressText:SetTextColor(unpack(muted))
  progressBar=CreateFrame('StatusBar',nil,chapterPanel)
  progressBar:SetSize(248,4);progressBar:SetPoint('TOPLEFT',440,-59)
  progressBar:SetStatusBarTexture('Interface\\Buttons\\WHITE8X8');progressBar:SetStatusBarColor(.50,.83,.75)
  progressBar:SetMinMaxValues(0,1)
  progressBar:EnableMouse(true)
  progressBar:SetScript('OnEnter',function(self)
   if not GameTooltip then return end
   GameTooltip:SetOwner(self,'ANCHOR_TOP')
   GameTooltip:SetText(('%d%% toward the next level'):format(math.floor(self:GetValue()*100)))
   GameTooltip:Show()
  end)
  progressBar:SetScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end)
  chapterTip=label(chapterPanel,14,79,676,51,13)
  chapterTip:SetTextColor(unpack(muted))
  objectivePanel=card(18,166,710,221,{.035,.066,.085,1})
  actionText=label(objectivePanel,16,12,676,18,11)
  currentTitle=label(objectivePanel,16,32,676,51,21)
  currentBody=label(objectivePanel,16,84,676,61,14)
  targetText=label(objectivePanel,16,151,676,26,13)
  targetText:SetTextColor(.59,.88,.83)
  locateButton=button(18,253,130,'Directions',function()
   G.Refresh()
   local crossZone=current and current.target and current.target.map~=currentMap()
   if following then
    if crossZone and ForeverCompanionQuestWaypoints.OpenMap then ForeverCompanionQuestWaypoints.OpenMap(current.target.map) end
    lastSignature=nil;G.Refresh()
    return
   end
   status:SetText(directions(current,crossZone) or 'No destination available.')
  end)
  followButton=button(157,253,124,'Follow: off',function()
   cfg().follow=not following
   if following then stopFollowing() else following=true;lastSignature=nil end;G.Refresh()
  end)
  skipButton=button(291,253,92,'Skip quest',function()
   if current then cfg().skip[current.id]=true;cfg().manualFocus=nil;page=1;G.Refresh() end
  end)
  backButton=button(393,253,142,'Restore skipped',function() cfg().skip={};page=1;G.Refresh() end)
  detailsButton=button(545,253,165,'Quest details',function()
   if current and (current.action=='Objective' or current.action=='Turn in') and ForeverCompanionOpenQuestGuide then ForeverCompanionOpenQuestGuide(current.id)
   elseif current then status:SetText(current.detail) end
  end)
  U.SetHoverHelp(chapterButton,'Choose chapter','Browse the Alliance or Horde route by level and zone.')
  U.SetHoverHelp(modeButton,'Leveling mode','Easy Solo favors easier quests. Assisted includes known group quests. Maximum Speed favors nearby turn-ins and efficient batches.')
  U.SetHoverHelp(compactButton,'Window size','Collapse upcoming steps to keep only the current objective visible.')
  U.SetHoverHelp(locateButton,'Directions','Start the Companion arrow for the current reported destination.')
  U.SetHoverHelp(followButton,'Follow the route','Update the arrow as the current quest objective changes.')
  U.SetHoverHelp(skipButton,'Skip quest','Defer this quest until restored. Dependent pickups still require actual completion.')
  U.SetHoverHelp(backButton,'Restore skipped quests','Put skipped quests back in the list of eligible route steps.')
  U.SetHoverHelp(detailsButton,'Quest details','Open the selected quest objectives or review pickup instructions.')
  nextText=label(frame,22,397,700,20,12);nextText:SetTextColor(unpack(accent))
  for i=1,3 do local b=button(18,421+(i-1)*32,710,'',function(self)
   if self.step then cfg().manualFocus=self.step.id;page=1;G.Refresh() end
  end)
   b.action=label(b,12,6,106,18,11);b.title=label(b,124,5,570,22,13)
   b:HookScript('OnEnter',function(self)
    if not GameTooltip or not self.step then return end
    GameTooltip:SetOwner(self,'ANCHOR_RIGHT')
    GameTooltip:SetText(self.step.title)
    GameTooltip:AddLine(self.step.detail,.82,.87,.90,true)
    if self.step.target then GameTooltip:AddLine(place(self.step.target),.59,.88,.83,true) end
    GameTooltip:Show()
   end)
   b:HookScript('OnLeave',function() if GameTooltip then GameTooltip:Hide() end end)
   rows[i]=b
  end
  local function wheel(_,delta) if not cfg().compact then page=page+(delta<0 and 1 or -1);G.Refresh() end end
  frame:EnableMouseWheel(true);frame:SetScript('OnMouseWheel',wheel)
  for _,b in ipairs(rows) do b:EnableMouseWheel(true);b:SetScript('OnMouseWheel',wheel) end
  prevButton=button(18,518,92,'Previous',function() page=page-1;G.Refresh() end)
  pageText=label(frame,124,524,480,21,12)
  nextButton=button(636,518,92,'Next',function() page=page+1;G.Refresh() end)
  U.SetHoverHelp(prevButton,'Previous steps','Browse the previous page of eligible route steps.')
  U.SetHoverHelp(nextButton,'More steps','Browse the next page of eligible route steps.')
  status=label(frame,24,552,698,44,12);status:SetTextColor(unpack(muted));frame:HookScript('OnHide',stopFollowing)
 end
 if not frame:IsShown() or not following then
  following=cfg().follow~=false and not ForeverCompanionQuestWaypoints.Active()
   and not (C_Map and call(C_Map.GetUserWaypoint))
 end
 layout();frame:Show();G.Refresh()
end
SLASH_FCWALKTHROUGH1='/fcguide'
SlashCmdList.FCWALKTHROUGH=G.Open
local watcher=CreateFrame('Frame')
for _,e in ipairs({'PLAYER_XP_UPDATE','QUEST_LOG_UPDATE','QUEST_ACCEPTED','QUEST_TURNED_IN','QUEST_REMOVED','PLAYER_ENTERING_WORLD','PLAYER_LEVEL_UP','ZONE_CHANGED','ZONE_CHANGED_NEW_AREA','PLAYER_REGEN_ENABLED'}) do pcall(watcher.RegisterEvent,watcher,e) end
local queued=false
watcher:SetScript('OnEvent',function()
 if not frame or not frame:IsShown() or queued then return end
 if C_Timer and C_Timer.After then queued=true;C_Timer.After(.25,function() queued=false;G.Refresh() end) else G.Refresh() end
end)

