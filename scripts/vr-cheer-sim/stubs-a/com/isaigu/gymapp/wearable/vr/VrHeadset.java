package com.isaigu.gymapp.wearable.vr;
public final class VrHeadset {
    public static final VrHeadset INSTANCE = new VrHeadset();
    public boolean linked() { return true; }
    public String playing() { return ""; }
    public void note(String s) { System.out.println("NOTE " + s); }
}
