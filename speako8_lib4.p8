baseline_w0pico-8 cartridge // http://www.pico-8.com
version 42
__lua__
left,right,up,down,fire1,fire2=0,1,2,3,4,5
buffer=0x8000
 
do 
    formant_table=split("aa,1,0,260,16,122,7,70,13,27,10,-25,10;ae,1,0,243,30,166,13,62,7,27,10,-25,10;AE,1,0,247,30,149,13,65,7,27,10,-25,10;ah,1,0,255,14,122,5,62,8,27,10,-25,10;ao,1,0,257,8,99,10,60,9,27,10,-25,10;aw,1,0,255,11,123,7,64,8,27,10,-25,10;AW,1,0,235,11,94,7,42,8,27,10,-25,10;ay,1,0,255,20,120,12,66,10,27,10,-25,10;AY,1,0,250,20,188,12,40,10,27,10,-25,10;eh,1,0,250,20,168,9,53,6,27,10,-25,10;EH,1,0,253,20,153,9,62,6,27,10,-25,10;rr,1,0,154,11,127,6,47,10,27,10,-25,10;RR,1,0,170,14,150,8,45,6,27,10,-25,10;ar,1,0,238,11,117,6,68,6,27,10,-25,10;AR,1,0,165,11,140,6,52,6,27,10,-25,10;er,1,0,240,14,165,8,46,6,27,10,-25,10;ER,1,0,170,14,150,8,45,6,27,10,-25,10;ir,1,0,290,12,190,8,32,7,27,10,-25,10;IR,1,0,175,12,155,8,42,7,27,10,-25,10;or,1,0,220,6,82,6,55,6,27,10,-25,10;OR,1,0,150,6,130,6,49,6,27,10,-25,10;ur,1,0,200,8,80,6,36,6,27,10,-25,10;UR,1,0,150,8,115,6,39,6,27,10,-25,10;ey,1,0,252,20,172,10,48,7,27,10,-25,10; EY,1,0,260,20,220,10,33,7,27,10,-25,10;ih,1,0,267,14,180,10,40,5,27,10,-25,10;IH,1,0,267,14,180,10,40,5,27,10,-25,10;iy,1,0,296,40,220,20,31,5,27,10,-25,10;IY,1,0,298,40,207,20,29,5,27,10,-25,10;ow,1,0,230,7,110,7,54,8,27,10,-25,10;OW,1,0,230,7,90,7,45,8,27,10,-25,10;oy,1,0,240,16,96,12,55,8,27,10,-25,10;OY,1,0,240,13,182,5,36,8,27,10,-25,10;uh,1,0,235,8,110,10,45,8,27,10,-25,10;UH,1,0,239,8,118,10,50,8,27,10,-25,10;uw,1,0,220,14,125,11,35,7,27,10,-25,10;UW,1,0,220,14,90,11,32,7,27,10,-25,10;l,1,0,280,28,105,10,33,5,27,10,-25,10;lx,1,0,285,7,80,6,45,8,27,10,-25,10;el,1,0,285,8,80,6,45,7,27,10,-25,10;r,1,0,156,7,126,6,46,6,27,10,-25,10;em,1,0,210,7,90,6,20,12,27,10,-25,10;EM,1,0,215,20,110,15,40,30,45,10,-25,10;m,1,0,215,20,110,15,40,30,45,10,-25,10;en,1,0,270,26,140,30,48,4,27,10,-25,10;EN,1,0,260,17,160,10,20,6,45,10,-25,10;n,1,0,260,17,160,10,20,6,45,10,-25,10;ng,1,0,205,10,169,15,48,10,45,16,-25,10;ch,0,1,240,27,170,11,30,20,27,10,-25,10;sh,0,1,240,28,165,11,40,20,27,10,-25,10;zh,.5,.5,240,25,165,14,30,22,27,10,-25,10;jh,1,0,240,27,170,11,20,5,27,10,-25,10;dh,1,0,270,19,115,10,30,6,27,10,-25,10;f,0,1,210,18,113,12,40,23,27,10,-25,10;s,0,1,270,22,140,10,40,20,27,10,-25,10;k,0,1,190,28,160,22,35,25,27,10,-25,10;p,0,1,215,22,110,15,40,30,27,10,-25,10;t,0,1,270,22,140,18,30,30,27,10,-25,10;g,1,0,190,19,160,15,25,7,27,10,-25,10;b,1,0,210,13,90,9,20,7,27,10,-25,10;d,1,0,270,18,140,12,20,7,27,10,-25,10;th,0,1,270,20,115,10,40,23,27,10,-25,10;v,.5,.5,210,13,113,10,30,6,27,10,-25,10;z,.5,.5,270,19,140,9,30,7,27,10,-25,10;w,1,0,215,6,61,8,29,5,27,10,-25,10;y,1,0,302,50,207,25,24,4,27,10,-25,10",";")

    --baseline_formant_space={{200,680},{600,2200},{1380,3020}} --low,hi
    --baseline_formant_width ={480,1600,1640 }
   -- baseline_formant_space={{20,48},{60,160},{138,164},{270,180},{-25,0}} --low,width
    baseline_formant_shift=split"0,0,0,0,0"
    baseline_formant_scale=split"1,1,1,1,1"
    baseline_bandwidth_scale=split"1,1,1,1,1"
    function set_voice(f0,inherent_f0,formant_scale,formant_shift, bandwidth_scale) 
        formant_scale=formant_scale or baseline_formant_scale
        formant_shift=formant_shift or baseline_formant_shift
        bandwidth_scale=bandwidth_scale or baseline_bandwidth_scale
        w0=f0 and 5512.5\f0 or baseline_w0
        phonemes={}
    --[[phonemes=
    {
        aa={av,af,{{f3,bw3},{f2,bw2},{f1,bw1},{fnzp,bwnzp}}},
    ae={av,af,{{f3,bw3},{f2,bw2},{f1,bw1},{fnzp,bwnzp}}},
    }
    ]]
        for i =1, #formant_table do 
            local row=split(formant_table[i])
            local phoneme=row[1]
            phonemes[phoneme]={row[2],row[3]} --{aa={av,af}}
            local resonators={}
            for j=4,12,2 do
                local k=(j-2)/2
                --{f,bw}
                
               -- printh(phoneme..": "..row[j]..", "..row[j+1])
                add(resonators,{row[j]*formant_scale[k]+formant_shift[k],row[j+1]*bandwidth_scale[k]})
            end
            add(phonemes[phoneme],resonators) ---{aa={av,af,resonators}}
        end
    end
    --set_voice(split".9,1.1,1,1,1",split"5,0,0,0,0",split".5,.5,.5,.5,.5")
  
    frames={}
    duration=0
    resonators={}
    --counter=0
    baseline_w0=40
    open=18
    tilt=6
    rising_slope=1/tilt
    falling_slope=1/(open-tilt) 
    smoothing=.6
    baseline_amplitude=5
   
    frication=0
    aspiration=.1
    vocalization=1-frication-aspiration
    gaussian_noise=0
    noise=0
    inherent_w0=5
    x0,y0,y1,e,pi=0,0,0,0x2.b7e1,0x3.243f
    b,c={},{}
    for bw=0,400 do
        local r=e^(-pi*bw/551.25) 
        b[bw],c[bw]=2*r,-r*r
    end
    --db=split"3.162,10,31.62,100,316,1000,3162,10000,31623" --db[6]=60 decibels = 1000 amplitude
    t=0
    dc=0
    function resonate(resonators,x0)
        
        for i=1, #resonators do
            local f,f_step,bw,bw_step,y1,y2=unpack(resonators[i]) --fc, f,f_step,bwc,bw,bw_step,y0,y1,y2
            local y0=y1
            local b,c=b[flr(bw)]*cos(f/551.25),c[flr(bw)]
            local a=1-b-c
            if f<0 then --anti-resonate
                y0=x0 -- y0 must be assigned before x0 update
                x0=(x0-b*y1-c*y2)/a
            else --resonate
                x0=a*x0+b*y1+c*y2
                y0=x0  -- y0 must be assigned after x0 update
            end
           
            f+=f_step
            bw+=bw_step
            resonators[i]={f,f_step,bw,bw_step,y0,y1}
        end
        return x0
    end



    function speako8()
            while stat(108)<255 do
                for i=0,255  do
                    if t==0 and duration < 1 then
                        if #frames>0 then
                            --[[ {
                duration*25, --duration
                av,
                af,
                ah,
                baseline_amplitude*amplitude_start, --starting amplitude
                baseline_amplitude*(amplitude_end-amplitude_start)/duration, --amplitude step
                baseline_wavelength*wavelength_start, --starting voice wavelength
                (wavelength_end-wavelength_start)*baseline_wavelength/duration,--voice wavelength step
            } ]]

                            duration,av,af,ah,amplitude0,amplitude_step,w0,w0_step, resonators=unpack(deli(frames,1))
                              
                            amplitude=baseline_amplitude*amplitude0

                            

             

                        else
                            return
                        end
                    end
                    noise=rnd(1)-.5
                    gaussian_noise+=(noise-gaussian_noise)/12 --gaussian white noise
                    if av >0 or ah>0 then
                        if t>open then -- part 3 closed vocal cords, flat slope
                            x0=0
                           
                        else
                            
                            --[[if t==tilt then -- apex
                                x0=1
                            
                            else]]if t<tilt then -- rising slope
                                x0+=rising_slope
                            else   -- falling slope
                                x0-=falling_slope
                            end
                        
                        end   
                        
                      --  y0+=(x0*av+x0*ah*gaussian_noise-y1) -- glottal source
                      dc=dc/w0*(w0-1)+x0/w0  --running average of dc voltage
                      y0=y0*smoothing+(1-smoothing)*(x0-dc)-- glottal source
                    end
                    if af >0 then
                        --y0+=af*gaussian_noise*(av>0 and av*x0*.5 or 1)
                        --y0+=af*gaussian_noise
                    end
                    y1=y0

                  --signal=y0*(av*smoothing+gaussian_noise*aspiration+ah*gaussian_noise) -- -open/2/w0*smoothing --dc=open/2/w0*smoothing
                  signal=resonate(resonators,y0)+af*gaussian_noise
                    
                    poke(buffer+i,signal*amplitude+127)
                    --poke(buffer+i,signal*amplitude*5+127)
             
                    
                    t=(t+1)%w0
                    duration-=1
                    amplitude+=amplitude_step
                    
                end
                serial(0x808,buffer,256)	
            end
    end
    function say(speech) --say"ae,0,55,1,1,1,1,1" Generate frames
        local segments=split(speech,";")
     
        frames={}
        r_previous=nil
        for segment in all(segments) do
            local phoneme,ah,duration,amplitude_start,amplitude_end,w0_start,w0_end,formant_start=unpack(split(segment))
            duration*=25 --convert duration units to ticks 
            av,af,resonators =unpack(phonemes[phoneme])
            local frame=
            {
                duration, --duration
                av,
                af,
                ah,
                baseline_amplitude*amplitude_start, --starting amplitude
                baseline_amplitude*(amplitude_end-amplitude_start)/duration, --amplitude step
                w0*w0_start, --starting voice wavelength
                (w0_end-w0_start)*w0/duration,--voice wavelength step
            }
           printh(duration.." "..baseline_amplitude*amplitude_start.." "..baseline_amplitude*amplitude_end.." "..(baseline_amplitude*(amplitude_end-amplitude_start)/duration))
            
            
            --[[phonemes=
            {       
                aa={av,af,{{f3,f3_step,bw3,bw3_step},{f2,f2_step,bw2,bw2_step},{f1,f1_step,bw1,bw1_step},{fnzp,fnzp_step,bwnzp,fnzp_step}}},
                aa={av,af,{{f3,f3_step,bw3,bw3_step},{f2,f2_step,bw2,bw2_step},{f1,f1_step,bw1,bw1_step},{fnzp,fnzp_step,bwnzp,fnzp_step}}},
            }
            ]]
            local r={}
            for i,resonator in pairs(resonators) do
                local f_target,bw_target=unpack(resonator)
                local f_length,bw_length=0,0 --distance between previous frame and current
                
                if r_previous then
                    f_length,bw_length=(f_target-r_previous[i][1])*formant_start,(bw_target-r_previous[i][3])*formant_start
                end

                add(r,{f_target-f_length,f_length/duration ,bw_target-bw_length,bw_length/duration,0,0}) --y1,y2 == 0,0

            end
            r_previous=r
            add(frame,r)
         
            add(frames,frame)
         
 
           
        end

    end
end



function _init()

    set_voice(200,nil,{1.2,1.2,1,1,1})

end
function _update()
    if btnp(0) then
       
        -- phoneme,ah,duration,amplitude_start,amplitude_end,w0_start,w0_end,formant_start
       say"t,0,1,1,.25,1,1,1;oy,0,55,.25,1,1,1,0;OY,0,55,1,0,1,1,1,0"
       -- say"oy,0,55,0,1,1,1,0;OY,0,55,1,0,1,1,1,0"
        --say"oy,0,55,0,1,1,1,0"
      --  say"OY,0,550,1,0,1,1,1,0"
        --say"rr,0,55,1,1,1,1,1"
      --counter=0
    end
    --if (btnp(1)) tilt+=1
    if (btnp(2)) smoothing-=1
    if (btnp(3)) smoothing+=1
    if (btnp(4)) aspiration-=.01
    if btnp(5) then 
        aspiration+=.01
        vocalization=1-frication-aspiration
    end

   speako8()
end
function _draw()
    cls()
    line(0,64,127,64,3)
    print("open "..open,0,0,8)
    print("tilt "..tilt.." rise "..rising_slope.." fall "..falling_slope,0,10,8)
    print("aspiration "..aspiration,0,20,8)
    print("dc "..dc,0,30,8)

    if (#resonators>0) print(flr(resonators[1][1]).." "..flr(resonators[2][1]).." "..flr(resonators[3][1]),0,120,8)


    for i=0,127 do
        cursamp=128-(peek(buffer+(i))/2)
        if i==0 then
            pset(i,cursamp,11)
        else
            line(i-1,prvsamp,i,cursamp,11)
            pset(i,cursamp,11)
        end
        prvsamp=cursamp
    end
   
end