{$IFDEF read_interface}


type
  PaiAnimInterpolation = ^TaiAnimInterpolation;
  TaiAnimInterpolation = longint;
const
  aiAnimInterpolation_Step = $0;
  aiAnimInterpolation_Linear = $1;
  aiAnimInterpolation_Spherical_Linear = $2;
  aiAnimInterpolation_Cubic_Spline = $3;
  _aiAnimInterpolation_Force32Bit = MaxInt;

type
  PaiVectorKey = ^TaiVectorKey;
  TaiVectorKey = record
    mTime: double;
    mValue: TaiVector3D;
    mInterpolation: TaiAnimInterpolation;
  end;

  PaiQuatKey = ^TaiQuatKey;
  TaiQuatKey = record
    mTime: double;
    mValue: TaiQuaternion;
    mInterpolation: TaiAnimInterpolation;
  end;

  PaiMeshKey = ^TaiMeshKey;
  TaiMeshKey = record
    mTime: double;
    mValue: dword;
  end;

  PaiMeshMorphKey = ^TaiMeshMorphKey;
  TaiMeshMorphKey = record
    mTime: double;
    mValues: Pdword;
    mWeights: Pdouble;
    mNumValuesAndWeights: dword;
  end;

type
  TaiAnimBehaviour = longint;
const
  aiAnimBehaviour_DEFAULT = $0;
  aiAnimBehaviour_CONSTANT = $1;
  aiAnimBehaviour_LINEAR = $2;
  aiAnimBehaviour_REPEAT = $3;
  _aiAnimBehaviour_Force32Bit = MaxInt;

type
  PaiNodeAnim = ^TaiNodeAnim;
  TaiNodeAnim = record
    mNodeName: TaiString;
    mNumPositionKeys: dword;
    mPositionKeys: PaiVectorKey;
    mNumRotationKeys: dword;
    mRotationKeys: PaiQuatKey;
    mNumScalingKeys: dword;
    mScalingKeys: PaiVectorKey;
    mPreState: TaiAnimBehaviour;
    mPostState: TaiAnimBehaviour;
  end;

  PaiMeshAnim = ^TaiMeshAnim;
  TaiMeshAnim = record
    mName: TaiString;
    mNumKeys: dword;
    mKeys: PaiMeshKey;
  end;

  PaiMeshMorphAnim = ^TaiMeshMorphAnim;
  TaiMeshMorphAnim = record
    mName: TaiString;
    mNumKeys: dword;
    mKeys: PaiMeshMorphKey;
  end;

  PaiAnimation = ^TaiAnimation;
  TaiAnimation = record
    mName: TaiString;
    mDuration: double;
    mTicksPerSecond: double;
    mNumChannels: dword;
    mChannels: ^PaiNodeAnim;
    mNumMeshChannels: dword;
    mMeshChannels: ^PaiMeshAnim;
    mNumMorphMeshChannels: dword;
    mMorphMeshChannels: ^PaiMeshMorphAnim;
  end;


  // === Konventiert am: 22-11-26 17:00:59 ===


{$ENDIF read_interface}


{$IFDEF read_implementation}



{$ENDIF read_implementation}
