<#-- @formatter:off -->
<#include "/mcitems.ftl">
<#include "/procedures.ftl">
<#assign blockBase = data.blockBase!"">
<#assign customProps = data.customProperties![]>
<#assign customBool = []>
<#assign customInt = []>
<#assign customEnum = []>
<#assign harvestLevel = 0>
<#if (data.vanillaToolTier!"") == "STONE"><#assign harvestLevel = 1><#elseif (data.vanillaToolTier!"") == "IRON"><#assign harvestLevel = 2><#elseif (data.vanillaToolTier!"") == "DIAMOND"><#assign harvestLevel = 3></#if>
<#macro blockLightLevel>
	<#if data.luminance?? && !hasProcedure(data.luminance) && data.luminance.getFixedValue() != 0>
		setLightLevel(${(data.luminance.getFixedValue() / 15.0)?c}f);
	</#if>
</#macro>
<#list customProps as property>
    <#if property.value()?is_boolean>
        <#assign customBool += [property]>
    <#elseif property.value()?is_number>
        <#assign customInt += [property]>
    <#elseif property.value()?is_string>
        <#assign customEnum += [property]>
    </#if>
</#list>
<#macro blockLootTableDrops>
		if (world instanceof WorldServer) {
			WorldServer worldServer = (WorldServer) world;
			LootTable table = worldServer.getLootTableManager()
					.getLootTableFromLocation(new ResourceLocation("${modid}:blocks/${registryname}"));
			LootContext context = new LootContext.Builder(worldServer).withLuck(fortune).build();
			drops.addAll(table.generateLootForPools(worldServer.rand, context));
		} else {
			super.getDrops(drops, world, pos, state, fortune);
		}
</#macro>
package ${package}.block;

import net.minecraft.block.Block;
import net.minecraft.block.BlockDoor;
import net.minecraft.block.BlockFence;
import net.minecraft.block.BlockFenceGate;
import net.minecraft.block.BlockPlanks;
import net.minecraft.block.BlockStairs;
import net.minecraft.block.BlockTrapDoor;
import net.minecraft.block.BlockWall;
import net.minecraft.block.SoundType;
import net.minecraft.block.material.MapColor;
import net.minecraft.block.material.Material;
import net.minecraft.block.properties.PropertyBool;
import net.minecraft.block.properties.PropertyEnum;
import net.minecraft.block.properties.PropertyInteger;
import net.minecraft.block.state.BlockStateContainer;
import net.minecraft.block.state.IBlockState;
import net.minecraft.entity.Entity;
import net.minecraft.entity.EntityLivingBase;
import net.minecraft.entity.player.EntityPlayer;
import net.minecraft.init.Blocks;
import net.minecraft.init.Items;
import net.minecraft.inventory.IInventory;
import net.minecraft.item.Item;
import net.minecraft.item.ItemStack;
import net.minecraft.util.EnumFacing;
import net.minecraft.util.EnumHand;
import net.minecraft.util.IStringSerializable;
import net.minecraft.util.NonNullList;
import net.minecraft.util.ResourceLocation;
import net.minecraft.util.math.AxisAlignedBB;
import net.minecraft.util.math.BlockPos;
import net.minecraft.world.IBlockAccess;
import net.minecraft.tileentity.TileEntity;
import net.minecraft.world.World;
import net.minecraft.world.WorldServer;
import net.minecraft.world.storage.loot.LootContext;
import net.minecraft.world.storage.loot.LootTable;
import net.minecraftforge.fml.relauncher.Side;
import net.minecraftforge.fml.relauncher.SideOnly;

<#if blockBase == "Stairs">
public class ${name}Block extends BlockStairs {

	public ${name}Block() {
		super(Blocks.STONE.getDefaultState());
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}
<#elseif blockBase == "Fence">
public class ${name}Block extends BlockFence {

	public ${name}Block() {
		super(Material.WOOD, MapColor.WOOD);
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}
<#elseif blockBase == "Wall">
public class ${name}Block extends BlockWall {

	public ${name}Block() {
		super(Blocks.COBBLESTONE);
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}
<#elseif blockBase == "Door">
public class ${name}Block extends BlockDoor {

	public ${name}Block() {
		super(Material.IRON);
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}
<#elseif blockBase == "TrapDoor">
public class ${name}Block extends BlockTrapDoor {

	public ${name}Block() {
		super(Material.IRON);
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}
<#elseif blockBase == "FenceGate">
public class ${name}Block extends BlockFenceGate {

	public ${name}Block() {
		super(BlockPlanks.EnumType.OAK);
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}
<#elseif blockBase == "Slab">
public class ${name}Block extends Block {

	public static final PropertyEnum<SlabPart> HALF = PropertyEnum.create("half", SlabPart.class);
	private static final AxisAlignedBB BOTTOM_AABB = new AxisAlignedBB(0.0D, 0.0D, 0.0D, 1.0D, 0.5D, 1.0D);
	private static final AxisAlignedBB TOP_AABB = new AxisAlignedBB(0.0D, 0.5D, 0.0D, 1.0D, 1.0D, 1.0D);
	private static final AxisAlignedBB FULL_AABB = new AxisAlignedBB(0.0D, 0.0D, 0.0D, 1.0D, 1.0D, 1.0D);

	public ${name}Block() {
		super(Material.ROCK);
		setDefaultState(this.blockState.getBaseState().withProperty(HALF, SlabPart.BOTTOM));
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
	}

	@Override protected BlockStateContainer createBlockState() {
		return new BlockStateContainer(this, HALF);
	}

	@Override public IBlockState getStateFromMeta(int meta) {
		return getDefaultState().withProperty(HALF, SlabPart.values()[meta % 3]);
	}

	@Override public int getMetaFromState(IBlockState state) {
		return state.getValue(HALF).ordinal();
	}

	@Override public AxisAlignedBB getBoundingBox(IBlockState state, IBlockAccess world, BlockPos pos) {
		SlabPart part = state.getValue(HALF);
		return part == SlabPart.DOUBLE ? FULL_AABB : (part == SlabPart.TOP ? TOP_AABB : BOTTOM_AABB);
	}

	@Override public AxisAlignedBB getCollisionBoundingBox(IBlockState state, IBlockAccess world, BlockPos pos) {
		return getBoundingBox(state, world, pos);
	}

	@Override public boolean isOpaqueCube(IBlockState state) {
		return state.getValue(HALF) == SlabPart.DOUBLE;
	}

	@Override public boolean isFullCube(IBlockState state) {
		return state.getValue(HALF) == SlabPart.DOUBLE;
	}

	@Override public IBlockState getStateForPlacement(World world, BlockPos pos, EnumFacing facing, float hitX, float hitY, float hitZ, int meta, EntityLivingBase placer) {
		return getDefaultState().withProperty(HALF, hitY > 0.5D ? SlabPart.TOP : SlabPart.BOTTOM);
	}

	@Override public boolean onBlockActivated(World world, BlockPos pos, IBlockState state, EntityPlayer player, EnumHand hand, EnumFacing facing, float hitX, float hitY, float hitZ) {
		ItemStack held = player.getHeldItem(hand);
		if (held.getItem() == Item.getItemFromBlock(this) && state.getValue(HALF) != SlabPart.DOUBLE) {
			if (!world.isRemote) {
				world.setBlockState(pos, state.withProperty(HALF, SlabPart.DOUBLE), 3);
				if (!player.capabilities.isCreativeMode) {
					held.shrink(1);
				}
			}
			return true;
		}
		return super.onBlockActivated(world, pos, state, player, hand, facing, hitX, hitY, hitZ);
	}

	@Override public void getDrops(NonNullList<ItemStack> drops, IBlockAccess world, BlockPos pos, IBlockState state, int fortune) {
		<#if data.useLootTableForDrops>
		<@blockLootTableDrops/>
		<#else>
		int count = state.getValue(HALF) == SlabPart.DOUBLE ? 2 : 1;
		<#if data.customDrop?? && !data.customDrop.isEmpty()>
		ItemStack drop = ${mappedMCItemToItemStackCode(data.customDrop, 1)};
		drop.setCount(drop.getCount() * count * ${data.dropAmount});
		drops.add(drop);
		<#else>
		drops.add(new ItemStack(this, count));
		</#if>
		</#if>
	}

	public enum SlabPart implements IStringSerializable {
		BOTTOM, TOP, DOUBLE;

		@Override public String getName() {
			return name().toLowerCase(java.util.Locale.ROOT);
		}
	}
<#else>
public class ${name}Block extends Block {

	public ${name}Block() {
		super(Material.ROCK);
		setUnlocalizedName("${modid}.${registryname}");
		setHardness(${data.hardness?c}f);
		setResistance(${data.resistance?c}f);
		setSoundType(SoundType.${generator.map(data.soundOnStep.getUnmappedValue(), "stepsounds")});
		<@blockLightLevel/>
		<#if customBool?has_content || customInt?has_content || customEnum?has_content>
		setDefaultState(this.blockState.getBaseState()
			<#list customBool as property>
				.withProperty(${property.property().getName()?replace("CUSTOM:", "")?upper_case}, ${property.value()?c})</#list>
			<#list customInt as property>
				.withProperty(${property.property().getName()?replace("CUSTOM:", "")?upper_case}, ${property.value()?c})</#list>
			<#list customEnum as property>
				.withProperty(${property.property().getName()?replace("CUSTOM:", "")?upper_case}, ${property.property().getName()?replace("CUSTOM:", "")?upper_case}Enum.${property.value()?upper_case?replace(" ", "_")?replace("-", "_")})</#list>
		);
		</#if>
	}

	<#list customBool as property>
	<#assign propName = property.property().getName()?replace("CUSTOM:", "")>
	public static final PropertyBool ${propName?upper_case} = PropertyBool.create("${propName?lower_case}");
	</#list>
	<#list customInt as property>
	<#assign propName = property.property().getName()?replace("CUSTOM:", "")>
	public static final PropertyInteger ${propName?upper_case} = PropertyInteger.create("${propName?lower_case}", ${property.property().getMin()?c}, ${property.property().getMax()?c});
	</#list>
	<#list customEnum as property>
	<#assign propName = property.property().getName()?replace("CUSTOM:", "")>
	public enum ${propName?upper_case}Enum implements IStringSerializable {
		<#list property.property().getArrayData() as value>${value?upper_case?replace(" ", "_")?replace("-", "_")}<#sep>, </#list>;

		@Override public String getName() {
			return name().toLowerCase(java.util.Locale.ROOT);
		}
	}

	public static final PropertyEnum<${propName?upper_case}Enum> ${propName?upper_case} = PropertyEnum.create("${propName?lower_case}", ${propName?upper_case}Enum.class);
	</#list>

	<#if customBool?has_content || customInt?has_content || customEnum?has_content>
	@Override protected BlockStateContainer createBlockState() {
		return new BlockStateContainer(this<#list customBool as property>, ${property.property().getName()?replace("CUSTOM:", "")?upper_case}</#list><#list customInt as property>, ${property.property().getName()?replace("CUSTOM:", "")?upper_case}</#list><#list customEnum as property>, ${property.property().getName()?replace("CUSTOM:", "")?upper_case}</#list>);
	}

	<#if customProps?size == 1>
	<#assign singleProp = customProps[0].property()>
	<#assign singleName = singleProp.getName()?replace("CUSTOM:", "")?upper_case>
	<#if customBool?has_content>
	@Override public IBlockState getStateFromMeta(int meta) {
		return getDefaultState().withProperty(${singleName}, (meta & 1) != 0);
	}

	@Override public int getMetaFromState(IBlockState state) {
		return state.getValue(${singleName}) ? 1 : 0;
	}
	<#elseif customInt?has_content>
	@Override public IBlockState getStateFromMeta(int meta) {
		return getDefaultState().withProperty(${singleName}, Math.min(Math.max(meta, ${singleProp.getMin()?c}), ${singleProp.getMax()?c}));
	}

	@Override public int getMetaFromState(IBlockState state) {
		return Math.min(Math.max(state.getValue(${singleName}) - ${singleProp.getMin()?c}, 0), 15);
	}
	<#elseif customEnum?has_content>
	@Override public IBlockState getStateFromMeta(int meta) {
		return getDefaultState().withProperty(${singleName}, ${singleName}Enum.values()[Math.min(Math.max(meta, 0), ${singleName}Enum.values().length - 1)]);
	}

	@Override public int getMetaFromState(IBlockState state) {
		return Math.min(state.getValue(${singleName}).ordinal(), 15);
	}
	</#if>
	<#else>
	@Override public IBlockState getStateFromMeta(int meta) {
		return getDefaultState();
	}

	@Override public int getMetaFromState(IBlockState state) {
		return 0;
	}
	</#if>
	</#if>
</#if>

	<#assign customBoxes = []>
	<#assign definedStates = data.getDefinedStates()![]>
	<#function hasPartialStateBox stateDef>
	<#if !(stateDef.boundingBoxes![])?has_content><#return false></#if>
	<#if stateDef.boundingBoxes?is_sequence><#assign stateBoxes = stateDef.boundingBoxes><#else><#assign stateBoxes = [stateDef.boundingBoxes]></#if>
	<#list stateBoxes as box>
	<#if !box.subtract && !(box.mx == 0 && box.my == 0 && box.mz == 0 && box.Mx == 16 && box.My == 16 && box.Mz == 16)><#return true></#if>
	</#list>
	<#return false>
	</#function>
	<#if blockBase != "Slab" && !data.isNotColidable>
	<#if (data.boundingBoxes![])?has_content>
	<#if data.boundingBoxes?is_sequence><#assign rawBoxes = data.boundingBoxes><#else><#assign rawBoxes = [data.boundingBoxes]></#if>
	<#list rawBoxes as box>
	<#assign boxIsFull = box.mx == 0 && box.my == 0 && box.mz == 0 && box.Mx == 16 && box.My == 16 && box.Mz == 16>
	<#if !box.subtract && (!boxIsFull || rawBoxes?size gt 1)><#assign customBoxes += [box]></#if>
	</#list>
	</#if>
	</#if>
	<#if customBoxes?has_content>
	<#assign solidBoxes = customBoxes>
	<#if solidBoxes?has_content>
	<#assign minX = 16><#assign minY = 16><#assign minZ = 16><#assign maxX = 0><#assign maxY = 0><#assign maxZ = 0>
	private static final AxisAlignedBB[] CUSTOM_BOUNDING_BOXES = new AxisAlignedBB[] {
		<#list solidBoxes as box>new AxisAlignedBB(${(box.mx / 16)?c}D, ${(box.my / 16)?c}D, ${(box.mz / 16)?c}D, ${(box.Mx / 16)?c}D, ${(box.My / 16)?c}D, ${(box.Mz / 16)?c}D)<#sep>, </#list>
	};
	private static final AxisAlignedBB CUSTOM_BOUNDING_BOX = CUSTOM_BOUNDING_BOXES[0];

	<#list definedStates as stateDef>
	<#assign stateIsInteger = false>
	<#list stateDef.stateMap.keySet() as mapProperty><#if stateDef.stateMap.get(mapProperty)?is_number><#assign stateIsInteger = true></#if></#list>
	<#if (stateDef.boundingBoxes![])?has_content && (stateDef.stateMap!{})?has_content && stateIsInteger && hasPartialStateBox(stateDef)>
	<#if stateDef.boundingBoxes?is_sequence><#assign stateRawBoxes = stateDef.boundingBoxes><#else><#assign stateRawBoxes = [stateDef.boundingBoxes]></#if>
	<#assign stateBoxes = []>
	<#list stateRawBoxes as box>
	<#if !box.subtract><#assign stateBoxes += [box]></#if>
	</#list>
	<#if stateBoxes?has_content>
	private static final AxisAlignedBB[] CUSTOM_STATE_BOXES_${stateDef?index} = new AxisAlignedBB[] {
		<#list stateBoxes as box>new AxisAlignedBB(${(box.mx / 16)?c}D, ${(box.my / 16)?c}D, ${(box.mz / 16)?c}D, ${(box.Mx / 16)?c}D, ${(box.My / 16)?c}D, ${(box.Mz / 16)?c}D)<#sep>, </#list>
	};
	</#if>
	</#if>
	</#list>

	@Override public AxisAlignedBB getBoundingBox(IBlockState state, IBlockAccess world, BlockPos pos) {
		<#list definedStates as stateDef>
		<#assign stateIsInteger = false>
		<#list stateDef.stateMap.keySet() as mapProperty><#if stateDef.stateMap.get(mapProperty)?is_number><#assign stateIsInteger = true></#if></#list>
		<#if (stateDef.boundingBoxes![])?has_content && (stateDef.stateMap!{})?has_content && stateIsInteger && hasPartialStateBox(stateDef)>
		if (<#list stateDef.stateMap.keySet() as mapProperty>state.getValue(${mapProperty.getName()?replace("CUSTOM:", "")?upper_case}) == ${stateDef.stateMap.get(mapProperty)?c}<#sep> && </#sep></#list>) {
			return CUSTOM_STATE_BOXES_${stateDef?index}[0];
		}
		</#if>
		</#list>
		return CUSTOM_BOUNDING_BOX;
	}

	@Override public AxisAlignedBB getCollisionBoundingBox(IBlockState state, IBlockAccess world, BlockPos pos) {
		return getBoundingBox(state, world, pos);
	}

	@Override public void addCollisionBoxToList(IBlockState state, World world, BlockPos pos, AxisAlignedBB entityBox, java.util.List<AxisAlignedBB> collidingBoxes, Entity entity, boolean isActualState) {
		<#list definedStates as stateDef>
		<#assign stateIsInteger = false>
		<#list stateDef.stateMap.keySet() as mapProperty><#if stateDef.stateMap.get(mapProperty)?is_number><#assign stateIsInteger = true></#if></#list>
		<#if (stateDef.boundingBoxes![])?has_content && (stateDef.stateMap!{})?has_content && stateIsInteger && hasPartialStateBox(stateDef)>
		if (<#list stateDef.stateMap.keySet() as mapProperty>state.getValue(${mapProperty.getName()?replace("CUSTOM:", "")?upper_case}) == ${stateDef.stateMap.get(mapProperty)?c}<#sep> && </#sep></#list>) {
			for (AxisAlignedBB box : CUSTOM_STATE_BOXES_${stateDef?index}) {
				addCollisionBoxToList(pos, entityBox, collidingBoxes, box);
			}
			return;
		}
		</#if>
		</#list>
		for (AxisAlignedBB box : CUSTOM_BOUNDING_BOXES) {
			addCollisionBoxToList(pos, entityBox, collidingBoxes, box);
		}
	}

	@Override public boolean isOpaqueCube(IBlockState state) {
		return false;
	}

	@Override public boolean isFullCube(IBlockState state) {
		return false;
	}
	</#if>
	</#if>

	<#if blockBase != "Slab" && data.isNotColidable>
	@Override public AxisAlignedBB getCollisionBoundingBox(IBlockState state, IBlockAccess world, BlockPos pos) {
		return NULL_AABB;
	}

	@Override public boolean isPassable(IBlockAccess world, BlockPos pos) {
		return true;
	}
	</#if>

	<#if (data.hasTransparency || data.transparencyType != "SOLID") && data.transparencyType?has_content>
	@SideOnly(Side.CLIENT)
	@Override public net.minecraft.util.BlockRenderLayer getBlockLayer() {
		return net.minecraft.util.BlockRenderLayer.${data.transparencyType?upper_case};
	}
	<#if blockBase != "Slab" && ((customBoxes![])?has_content == false)>
	@Override public boolean isOpaqueCube(IBlockState state) {
		return false;
	}

	@Override public boolean isFullCube(IBlockState state) {
		return false;
	}
	</#if>
	</#if>

	<#if data.destroyTool?has_content && data.destroyTool != "Not specified">
	{
		setHarvestLevel("${data.destroyTool}", ${harvestLevel});
	}
	<#if data.requiresCorrectTool>
	@Override public boolean canHarvestBlock(IBlockAccess world, BlockPos pos, EntityPlayer player) {
		if (!super.canHarvestBlock(world, pos, player)) {
			return false;
		}
		ItemStack held = player.getHeldItemMainhand();
		return held.getItem().getHarvestLevel(held, "${data.destroyTool}", player, world.getBlockState(pos)) >= ${harvestLevel};
	}
	</#if>
	</#if>

	<#if hasProcedure(data.placingCondition)>
	@Override public boolean canPlaceBlockAt(World world, BlockPos pos) {
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = getDefaultState();
		Entity entity = null;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		return <@procedureOBJToConditionCode data.placingCondition/>;
	}

	public boolean canBlockStay(World world, BlockPos pos, IBlockState state) {
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = null;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		return <@procedureOBJToConditionCode data.placingCondition/>;
	}

	<#if !hasProcedure(data.onNeighbourBlockChanges)>
	@Override public void neighborChanged(IBlockState state, World world, BlockPos pos, Block block, BlockPos fromPos) {
		super.neighborChanged(state, world, pos, block, fromPos);
		if (!canBlockStay(world, pos, state)) {
			world.destroyBlock(pos, true);
		}
	}
	</#if>
	</#if>

	<#if data.hasInventory>
	@Override public boolean hasTileEntity(IBlockState state) {
		return true;
	}

	@Override public TileEntity createTileEntity(World world, IBlockState state) {
		return new ${package}.block.entity.${name}BlockEntity();
	}

	<#if data.inventoryDropWhenDestroyed>
	@Override public void breakBlock(World world, BlockPos pos, IBlockState state) {
		TileEntity tile = world.getTileEntity(pos);
		if (tile instanceof IInventory) {
			IInventory inventory = (IInventory) tile;
			for (int i = 0; i < inventory.getSizeInventory(); i++) {
				ItemStack stack = inventory.getStackInSlot(i);
				if (!stack.isEmpty()) {
					spawnAsEntity(world, pos, stack);
				}
			}
		}
		super.breakBlock(world, pos, state);
	}
	</#if>
	</#if>

	<#if blockBase != "Slab" && !data.useLootTableForDrops && data.customDrop?? && !data.customDrop.isEmpty()>
	@Override public void getDrops(NonNullList<ItemStack> drops, IBlockAccess world, BlockPos pos, IBlockState state, int fortune) {
		drops.add(${mappedMCItemToItemStackCode(data.customDrop, data.dropAmount)});
	}
	</#if>

	<#if blockBase != "Slab" && data.useLootTableForDrops>
	@Override public void getDrops(NonNullList<ItemStack> drops, IBlockAccess world, BlockPos pos, IBlockState state, int fortune) {
		<@blockLootTableDrops/>
	}
	</#if>

	<#if blockBase != "Slab" && data.xpAmountMax gt 0>
	@Override public int getExpDrop(IBlockState state, IBlockAccess world, BlockPos pos, int fortune) {
		return ${data.xpAmountMin} + (int) (Math.random() * ${data.xpAmountMax - data.xpAmountMin + 1});
	}
	</#if>

	<#if data.tickRandomly || hasProcedure(data.onRandomUpdateEvent)>
	{
		setTickRandomly(true);
	}
	</#if>

	<#if hasProcedure(data.onTickUpdate) && !data.tickRandomly>
	@Override public int tickRate(World world) {
		return ${data.tickRate?c};
	}

	@Override public void updateTick(World world, BlockPos pos, IBlockState state, java.util.Random rand) {
		super.updateTick(world, pos, state, rand);
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = null;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		<@procedureOBJToCode data.onTickUpdate/>
		<#if data.tickRate gt 0>
		world.scheduleUpdate(pos, this, this.tickRate(world));
		</#if>
	}
	</#if>

	<#if hasProcedure(data.onRandomUpdateEvent) || (hasProcedure(data.onTickUpdate) && data.tickRandomly)>
	@Override public void randomTick(World world, BlockPos pos, IBlockState state, java.util.Random rand) {
		super.randomTick(world, pos, state, rand);
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = null;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		<#if hasProcedure(data.onRandomUpdateEvent)>
		<@procedureOBJToCode data.onRandomUpdateEvent/>
		</#if>
		<#if hasProcedure(data.onTickUpdate) && data.tickRandomly>
		<@procedureOBJToCode data.onTickUpdate/>
		</#if>
	}
	</#if>

	<#if hasProcedure(data.onBlockAdded) || (hasProcedure(data.onTickUpdate) && !data.tickRandomly && data.tickRate gt 0)>
	@Override public void onBlockAdded(World world, BlockPos pos, IBlockState state) {
		super.onBlockAdded(world, pos, state);
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = null;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		<@procedureOBJToCode data.onBlockAdded/>
		<#if hasProcedure(data.onTickUpdate) && !data.tickRandomly && data.tickRate gt 0>
		world.scheduleUpdate(pos, this, this.tickRate(world));
		</#if>
	}
	</#if>

	<#if hasProcedure(data.onNeighbourBlockChanges)>
	@Override public void neighborChanged(IBlockState state, World world, BlockPos pos, Block block, BlockPos fromPos) {
		super.neighborChanged(state, world, pos, block, fromPos);
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = null;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		<@procedureOBJToCode data.onNeighbourBlockChanges/>
	}
	</#if>

	<#if hasProcedure(data.onEntityWalksOn)>
	@Override public void onEntityWalk(World world, BlockPos pos, Entity walker) {
		super.onEntityWalk(world, pos, walker);
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = world.getBlockState(pos);
		Entity entity = walker;
		EnumFacing direction = null;
		ItemStack itemstack = ItemStack.EMPTY;
		<@procedureOBJToCode data.onEntityWalksOn/>
	}
	</#if>

	<#if hasProcedure(data.onDestroyedByPlayer)>
	@Override public boolean removedByPlayer(IBlockState state, World world, BlockPos pos, EntityPlayer player, boolean willHarvest) {
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = player;
		EnumFacing direction = null;
		ItemStack itemstack = player.getHeldItemMainhand();
		<@procedureOBJToCode data.onDestroyedByPlayer/>
		return super.removedByPlayer(state, world, pos, player, willHarvest);
	}
	</#if>

	<#if blockBase != "Slab" && (hasProcedure(data.onRightClicked) || ((data.openGUIOnRightClick!false) && (data.guiBoundTo!"")?has_content))>
	@Override public boolean onBlockActivated(World world, BlockPos pos, IBlockState state, EntityPlayer player, EnumHand hand, EnumFacing facing, float hitX, float hitY, float hitZ) {
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		Entity entity = player;
		EnumFacing direction = facing;
		ItemStack itemstack = player.getHeldItem(hand);
		<#if (data.openGUIOnRightClick!false) && (data.guiBoundTo!"")?has_content>
		if (!player.isSneaking()) {
			if (!world.isRemote) {
				${package}.init.${JavaModName}GUIs.open(player, ${package}.init.${JavaModName}GUIs.idForName("${data.guiBoundTo}"), world, pos.getX(), pos.getY(), pos.getZ());
			}
			return true;
		}
		</#if>
		<#if hasProcedure(data.onRightClicked)>
		<@procedureOBJToCode data.onRightClicked/>
		</#if>
		return <#if hasProcedure(data.onRightClicked)>true<#else>false</#if>;
	}
	</#if>

	<#if data.luminance?? && hasProcedure(data.luminance)>
	@Override public int getLightValue(IBlockState state, IBlockAccess world, BlockPos pos) {
		double x = pos.getX(), y = pos.getY(), z = pos.getZ();
		IBlockState blockstate = state;
		return (int) Math.max(0.0D, Math.min(15.0D, <@procedureOBJToNumberCode data.luminance/>));
	}
	</#if>
}
<#-- @formatter:on -->
