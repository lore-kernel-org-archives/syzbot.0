Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798276006;
	b=TAQ32/WEH9XVKdH960tMKAh+Uhv7e6W0Ppy2+ucPm/jAYnAtMQjfTJ2/1FPdeoqNKNC4
	 cyipHpenwQ2M3n1QKxa1XMmyUnXFGidlgxuwzIvE0MmhILY3TfSM5e0IyfSG6prMSIlDv
	 mxb9M0EZ9Hk4f3joZy/AB2LZyuL5baWuUS+KdtZ3rrljmSCyeXf9ZNprV415gOooMGw4G
	 4pw9JNqU3+qcsNV3lVjXf3q1gFhEYDkE/+6JTzu7qSoyR1ZKh+L2NMOZaj5v4ZBsQvVRJ
	 VwlupRsI+lfy6zzxD8CwZNkKqNvPNng+hXS9Qs1aVjX0sDHCwx8rzNVIIydQeSzhykA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pt1uko0LBsgr9Dvda0d1XORXuj3tDdOgfbLOzlMNrA0=;
	b=ojP65E5krT/NyEpQsfEyqs1wGQjyG+kK4MXx0YvCFrfUtd2tBPs+AMxdvMwJQs8OkVnu
	 /BLo/aPXM3+KhzODdQqhWteGfSiNpGbOzIoSGlKx6zmC3q+6dQxzFX3vCQ58ClGuisNmT
	 7tl4oWpEnA7UNjUtb6zaLUoCxhfUuCTpGYAA/dulyF3eC2Hre9bHBl4zDRQ8veukvnfN3
	 RN5GTdOKuG2sFPUYEmTdszr7jdkpra/toevqbet+Tyqh744dCfujk4L4AuOSzfadajDcG
	 WVGcnArOK0DtIjM1QH/1WuaXjHJC7nOU4BIvY+A3ucwHQq5NXLtKFCYA9JxL+9knQHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jl2eCq4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5751C606A31A
	for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 09:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5751C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jl2eCq4Y
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-6df5e315bd1so4481534eaf.2
        for <syzbot@lists.linux.dev>; Sat, 26 Dec 2026 01:06:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798276005; cv=none;
        d=google.com; s=arc-20260327;
        b=h+gRxsxeQU27ctliXEMKbcG2VXf6H1FMF+8HdlYwTLzh7Srg+NFKOuLlyB4AVFEDoP
         nQtQQ3yajgJCaUgDEnl+gcD2szVLEnuC01ptUwYvFgN5czR9XLqf0MK8gZ41rDJHSK2w
         lKbziAJyQ9P2lcW++1e6PekCf+TVMzsA1S+pLh/lWCwU9thvTzplkInQGfZE7/2oaInW
         /LCOrYgAsAJOotKy2X3+AnqeW+4igM3WE6qxvZ++135M+cnK/y0LMO516UbeKeD0qppV
         jZvtYr7A33hnEympIWjp2JazkjhyyM+i7wwoxMZRlI7IubszdRUsUbIhkB2X+6HgZW1R
         KG4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Pt1uko0LBsgr9Dvda0d1XORXuj3tDdOgfbLOzlMNrA0=;
        fh=LGHQDgRmnGvsyzhrXDBNE6FpZH6kMBPWlHJpD2oJc2c=;
        b=QiYhsBsgTfqnkFvixJhurcKFi4hK79btJRFl8pn3t0f1+/sKHUbASd8e0BCsKDi01q
         c7aegkwBmtV9FzfasY4AoaCw360nTABruf7j/3oUWz9reNCu5SzeHZR91Uvet62YJ1E1
         hYke+W3Is3/JarWdVkedaDCmncY235l5lnxXWaKArHYNO8TLmANio7TcQHGk20W5cNsb
         wqNY2MIWLhfYbDCObs5f6fLITrk4SCkdzdFxezU85eLq9yC+mKfpi8tH+6C3HVnm7RnD
         1TvRht/HDg4JZ1GIyQ8eLktsfhuTaCiPnbFF3OXVbB280y5rtp/GVchQkZ2eZfp8KW/W
         Giug==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798276005; x=1798880805; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pt1uko0LBsgr9Dvda0d1XORXuj3tDdOgfbLOzlMNrA0=;
        b=jl2eCq4YGrgtsnCyJXyphyD5GZU8ehQ2z0iQ8jJkkxj6qfVUrppFBR93fsRoYzQmnP
         5o2oLzzcRgCoDZntJNYGK1WImh38WGdmO8tBTJfnDMmmQg3tIYs3uLA0ODz/aOkBELHG
         powpOkaeTDav0kiJU3DrMWmuFLHFwHoMWWQ0Ml0VPnmKASrSOmJ5ZRjPaaiRAu7OnECJ
         sqSm9/7fqSc6hcWXaMWSPulkq88CxPeNlvpdPgyzAimagZSvEOwckcLOBmFF/xWyvqHs
         JsC9f/Oo44Ij9600iDfzJ/n0I7IHHw2Zz45Aw+RzwrSS19rfusfXTupBhqsqNHqA0Y15
         5RfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276005; x=1798880805;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pt1uko0LBsgr9Dvda0d1XORXuj3tDdOgfbLOzlMNrA0=;
        b=KYEn8baY0n1A3HQB0kzbdDa4vpeY3GnvydUWeh+d68wiPxZp6cMq54rOd8F7m7jPac
         8VNsEGeR0T6Nt+46NhrPWKUgXx9rypMFDcs5oed8X1/6jH9RbQ17oaK2SOQu/PJGZM0l
         rAHbLj8CSRbrhFndKQzaI0ZD5b1pqB7XPmzGxnhp+Tx1zMqe/qIiOivHE7yuWMle12IL
         kEWYftevQo6l6JD137AuO0Bw8JytgupzCUTgiDmEhrJ+8XgeX4PhlQOzavhFQAar1Y61
         PRZVv7unynzQtwMSdnfFeDuyHrP8DC9QArPGWDiAiMMeej9yQn0gbSsNjbReF8X7vPf0
         Rjmw==
X-Forwarded-Encrypted: i=1; AL+hErEmPaAXBv4ncMVJnekMb1J4NAS0ggLjtAOqmMkK005tC0ZH2XLYJhWJq6jS0qGvb1QDbjm+dN8=@lists.linux.dev
X-Gm-Message-State: AB4q+uHZC6lWYU74woX9UfHN1CxG0o1aRxVbPgs8AGAh9Npem+JX6z7+
	nWzDvIA/42ChhAajt1VEk8pt5VoXkBl5AxVhRtCQuFULcnqt5JLHWrdxAMbOyxrX6MhfsxYTiza
	7utKAARveM24B2I/szfl3S1Hm0J9W0zp4B/HCrYKDepWyR7LZpezZlmNy
X-Gm-Gg: AZFdTZfXW1SgDtwpqfF/q0S2PpmmA39LIbnwIWXBZ2kOnQNNXVhXJg4Z7Y7fgj51JIK
	D5TZjmUx9tn/63xXrKPuOAhm4O1rtmqWQYxWtwJS1QsEFw66vpvhGb4LvJEv+wM1PYrT7Ws9e/g
	CNgpuHQGgLtARixTo+I6m77KU4UMzIdSlhgTb01wITbLTld6UMABo4Ln8sbAsE+IBQKK/9fzPLe
	TeBrMyffJJygqb0lcEWAtQulGWluG9/qn7tT4RuI0g4jwk8ls8I4q+riCcIQUSotF6eRTbFS5LS
	dlhJ7DM9qDPL+Cc/fl0r61NeXTlvoKYmZLfq17ZluU6intTovMxnPw88FckfkcGsZF7iI6x066X
	SmWYidOxTvA3VPFTiDQCjX6e9/LQq3TDUkow5sk6ebGVMKqBfm9WNYlfQtQt0xOJUQJmiLVTeCr
	mA5VkhLbPJibmyQatkTJlujEX2YCfn/KjIxahdfdKIZUDD/b3NV73CidtHtd9OyzSwrQY5mksT9
	yRvOoX+BAWJ/WZhuuNsJESFldSNDbLi
X-Received: by 2002:a05:6820:f00d:b0:734:d378:bd88 with SMTP id
 006d021491bc7-73ac75e3c77mr11328008eaf.63.1798276004656; Sat, 26 Dec 2026
 01:06:44 -0800 (PST)
X-Mailing-List: syzbot@lists.linux.dev
List-Id: <syzbot.lists.linux.dev>
List-Post: <mailto:syzbot@lists.linux.dev>
List-Help: <mailto:syzbot+help@lists.linux.dev>
List-Subscribe: <mailto:syzbot+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:syzbot+unsubscribe@lists.linux.dev>
List-Owner: <mailto:syzbot+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <8268fdf3-a9b6-4b21-8954-b2e76556d2ab@mail.kernel.org>
In-Reply-To: <8268fdf3-a9b6-4b21-8954-b2e76556d2ab@mail.kernel.org>
From: Aleksandr Nogikh <nogikh@google.com>
Date: Sat, 26 Dec 2026 10:06:33 +0100
X-Gm-Features: Aa3M54otCQHeBR-oJa9nlScOm01JuC_z4NRpIY14SN9V_OCaRTVXE_sjnPuUeBc
Message-ID: <CANp29Y7nwstjbLdz8HJVr97zud9_aAHNos-Dsic5rUD7h4rKGQ@mail.gmail.com>
Subject: Re: [PATCH RFC] media: dvb_frontend: fix fe->dvb use-after-free after unregister
To: syzbot <syzbot@kernel.org>
Cc: syzkaller-upstream-moderation@googlegroups.com, syzbot@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

#syz reject

On Fri, Dec 25, 2026 at 12:55=E2=80=AFPM 'syzbot' via
syzkaller-upstream-moderation
<syzkaller-upstream-moderation@googlegroups.com> wrote:
>
> struct dvb_adapter is not reference counted, yet dvb_register_frontend()
> stores a raw pointer to it in fe->dvb. Because dvb_unregister_frontend()
> returns immediately without waiting for open frontend file descriptors to
> close, drivers that embed struct dvb_adapter in their device context can
> unregister and free it while userspace still holds an open descriptor. Wh=
en
> that descriptor is later closed, dvb_frontend_release() dereferences the
> dangling fe->dvb pointer to lock fe->dvb->mdev_lock (and can also access
> fe->dvb->device via dev_dbg() or invoke fe->ops.ts_bus_ctrl() on freed
> driver state), triggering a slab-use-after-free in mutex_lock_nested() /
> dvb_frontend_release(), or under PREEMPT_RT a spinlock bad magic error
> followed by a UBSAN out-of-bounds index in decode_tail(). In addition,
> dvb_frontend_do_ioctl() and dvb_frontend_poll() dereference fe->dvb->devi=
ce
> before checking exit state, dvb_frontend_compat_ioctl() does not check
> fe->exit, and fe->exit is not reliably set to DVB_FE_DEVICE_REMOVED when =
no
> tuning thread is running.
>
> Add dvb_deactivate_device() to destroy the device node, clear
> dvb_minors[dvbdev->minor], and drop the minor table reference under
> minor_rwsem, and have dvb_remove_device() reuse it idempotently. Add a
> per-frontend release_mutex in struct dvb_frontend_private (initialized in
> dvb_register_frontend() and destroyed in __dvb_frontend_free()). In
> dvb_unregister_frontend(), deactivate the device first so no
> dvb_frontend_open() call can run concurrently or start afterward. Next,
> under release_mutex, set fe->exit to DVB_FE_DEVICE_REMOVED with a memory
> barrier, wake event waiters, stop the tuning thread, drain in-flight ioct=
ls
> via fepriv->sem, disable any active media source under mdev_lock and
> graph_mutex if fds remain open (while dvbdev->entity and fe->dvb are stil=
l
> valid), clear fe->dvb to NULL, and wake fepriv->wait_queue and
> dvbdev->wait_queue. Finally, take frontend_mutex to call
> dvb_remove_device() and drop the registration reference with
> dvb_frontend_put().
>
> Ensure DVB_FE_DEVICE_REMOVED cannot be overwritten by introducing
> dvb_frontend_set_exit() using try_cmpxchg() and changing
> dvb_frontend_thread() to set DVB_FE_NORMAL_EXIT instead of
> DVB_FE_DEVICE_REMOVED when kthread_should_stop() is true. In
> dvb_frontend_stop(), drop sema_init(&fepriv->sem, 1) to avoid corrupting
> the semaphore while concurrent waiters contend on it, and clear
> fepriv->thread and release fepriv->sem if kthread_stop() returns -EINTR.
> Update dvb_frontend_get_event() to replace dvb_frontend_test_event() and
> wait_woken() with a wait_event_interruptible() loop that also wakes when
> fe->exit !=3D DVB_FE_NO_EXIT and returns -ENODEV on exit. Serialize
> dvb_generic_release() and final-user cleanup in dvb_frontend_release()
> under release_mutex, skipping mdev_lock/disable_source() and
> ts_bus_ctrl(fe, 0) once DVB_FE_DEVICE_REMOVED is set while keeping
> dvb_frontend_put() outside the lock. Remove the fe->dvb->device debug
> prints from dvb_frontend_release() and dvb_frontend_poll(), return EPOLLE=
RR
> | EPOLLHUP from dvb_frontend_poll() after removal, move the debug print i=
n
> dvb_frontend_do_ioctl() after the fe->exit check, and add the fe->exit
> check to dvb_frontend_compat_ioctl(). Use READ_ONCE() when reading fe->ex=
it
> across these paths.
>
> fe->ops.ts_bus_ctrl(fe, 0) is intentionally not called from
> dvb_unregister_frontend() and is skipped on post-unregister release,
> because invoking driver callbacks during disconnect can deadlock on drive=
r
> locks or perform invalid hardware accesses on a removed device.
>
> Fixes: fe35637b0a9f ("[media] dvb_frontend: eliminate blocking wait in dv=
b_unregister_frontend()")
> Assisted-by: Gemini:gemini-helium Gemini:gemini-4-carbon Gemini:gemini-3.=
8-flash syzbot
> Reported-by: syzbot+a4419849944ef2abbfc4@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Da4419849944ef2abbfc4
> Link: https://syzkaller.appspot.com/ai_job?id=3Dd0268079-ea4c-4bbd-8efb-8=
55da4a6b616
> To: <linux-media@vger.kernel.org>
> To: "Mauro Carvalho Chehab" <mchehab@kernel.org>
> To: "Max Kellermann" <max@duempel.org>
> Cc: "Hans Verkuil" <hverkuil+cisco@kernel.org>
> Cc: "Ricardo Ribalda" <ribalda@chromium.org>
>
> ---
> diff --git a/drivers/media/dvb-core/dvb_frontend.c b/drivers/media/dvb-co=
re/dvb_frontend.c
> index 0286da57f..fa8366d4b 100644
> --- a/drivers/media/dvb-core/dvb_frontend.c
> +++ b/drivers/media/dvb-core/dvb_frontend.c
> @@ -31,6 +31,7 @@
>  #include <linux/ktime.h>
>  #include <linux/compat.h>
>  #include <linux/lockdep.h>
> +#include <linux/cleanup.h>
>  #include <asm/processor.h>
>
>  #include <media/dvb_frontend.h>
> @@ -97,6 +98,7 @@ struct dvb_frontend_private {
>         struct dvb_frontend_parameters parameters_out;
>         struct dvb_fe_events events;
>         struct semaphore sem;
> +       struct mutex release_mutex;
>         struct list_head list_head;
>         wait_queue_head_t wait_queue;
>         struct task_struct *thread;
> @@ -141,6 +143,8 @@ static void __dvb_frontend_free(struct dvb_frontend *=
fe)
>
>         dvb_frontend_invoke_release(fe, fe->ops.release);
>
> +       if (fepriv)
> +               mutex_destroy(&fepriv->release_mutex);
>         kfree(fepriv);
>  }
>
> @@ -268,18 +272,6 @@ static void dvb_frontend_add_event(struct dvb_fronte=
nd *fe,
>         wake_up_interruptible(&events->wait_queue);
>  }
>
> -static int dvb_frontend_test_event(struct dvb_frontend_private *fepriv,
> -                                  struct dvb_fe_events *events)
> -{
> -       int ret;
> -
> -       up(&fepriv->sem);
> -       ret =3D events->eventw !=3D events->eventr;
> -       down(&fepriv->sem);
> -
> -       return ret;
> -}
> -
>  static int dvb_frontend_get_event(struct dvb_frontend *fe,
>                                   struct dvb_frontend_event *event, int f=
lags)
>  {
> @@ -294,26 +286,30 @@ static int dvb_frontend_get_event(struct dvb_fronte=
nd *fe,
>         }
>
>         if (events->eventw =3D=3D events->eventr) {
> -               struct wait_queue_entry wait;
> -               int ret =3D 0;
> +               int ret;
>
>                 if (flags & O_NONBLOCK)
>                         return -EWOULDBLOCK;
>
> -               init_waitqueue_entry(&wait, current);
> -               add_wait_queue(&events->wait_queue, &wait);
> -               while (!dvb_frontend_test_event(fepriv, events)) {
> -                       wait_woken(&wait, TASK_INTERRUPTIBLE, 0);
> -                       if (signal_pending(current)) {
> -                               ret =3D -ERESTARTSYS;
> -                               break;
> -                       }
> +               while (events->eventw =3D=3D events->eventr) {
> +                       if (READ_ONCE(fe->exit) !=3D DVB_FE_NO_EXIT)
> +                               return -ENODEV;
> +
> +                       up(&fepriv->sem);
> +                       ret =3D wait_event_interruptible(events->wait_que=
ue,
> +                                                      READ_ONCE(events->=
eventw) !=3D
> +                                                      READ_ONCE(events->=
eventr) ||
> +                                                      READ_ONCE(fe->exit=
) !=3D
> +                                                      DVB_FE_NO_EXIT);
> +                       down(&fepriv->sem);
> +                       if (ret)
> +                               return ret;
>                 }
> -               remove_wait_queue(&events->wait_queue, &wait);
> -               if (ret < 0)
> -                       return ret;
>         }
>
> +       if (READ_ONCE(fe->exit) !=3D DVB_FE_NO_EXIT)
> +               return -ENODEV;
> +
>         mutex_lock(&events->mtx);
>         *event =3D events->events[events->eventr];
>         events->eventr =3D (events->eventr + 1) % MAX_EVENT;
> @@ -622,11 +618,21 @@ static void dvb_frontend_swzigzag(struct dvb_fronte=
nd *fe)
>         }
>  }
>
> +static void dvb_frontend_set_exit(struct dvb_frontend *fe, unsigned int =
exit)
> +{
> +       unsigned int old =3D READ_ONCE(fe->exit);
> +
> +       do {
> +               if (old =3D=3D DVB_FE_DEVICE_REMOVED)
> +                       return;
> +       } while (!try_cmpxchg(&fe->exit, &old, exit));
> +}
> +
>  static int dvb_frontend_is_exiting(struct dvb_frontend *fe)
>  {
>         struct dvb_frontend_private *fepriv =3D fe->frontend_priv;
>
> -       if (fe->exit !=3D DVB_FE_NO_EXIT)
> +       if (READ_ONCE(fe->exit) !=3D DVB_FE_NO_EXIT)
>                 return 1;
>
>         if (fepriv->dvbdev->writers =3D=3D 1)
> @@ -689,7 +695,7 @@ static int dvb_frontend_thread(void *data)
>                         /* got signal or quitting */
>                         if (!down_interruptible(&fepriv->sem))
>                                 semheld =3D true;
> -                       fe->exit =3D DVB_FE_NORMAL_EXIT;
> +                       dvb_frontend_set_exit(fe, DVB_FE_NORMAL_EXIT);
>                         break;
>                 }
>
> @@ -796,9 +802,9 @@ static int dvb_frontend_thread(void *data)
>
>         fepriv->thread =3D NULL;
>         if (kthread_should_stop())
> -               fe->exit =3D DVB_FE_DEVICE_REMOVED;
> +               dvb_frontend_set_exit(fe, DVB_FE_NORMAL_EXIT);
>         else
> -               fe->exit =3D DVB_FE_NO_EXIT;
> +               dvb_frontend_set_exit(fe, DVB_FE_NO_EXIT);
>         mb();
>
>         if (semheld)
> @@ -813,16 +819,17 @@ static void dvb_frontend_stop(struct dvb_frontend *=
fe)
>
>         dev_dbg(fe->dvb->device, "%s:\n", __func__);
>
> -       if (fe->exit !=3D DVB_FE_DEVICE_REMOVED)
> -               fe->exit =3D DVB_FE_NORMAL_EXIT;
> +       dvb_frontend_set_exit(fe, DVB_FE_NORMAL_EXIT);
>         mb();
>
>         if (!fepriv->thread)
>                 return;
>
> -       kthread_stop(fepriv->thread);
> +       if (kthread_stop(fepriv->thread) =3D=3D -EINTR) {
> +               fepriv->thread =3D NULL;
> +               up(&fepriv->sem);
> +       }
>
> -       sema_init(&fepriv->sem, 1);
>         fepriv->state =3D FESTATE_IDLE;
>
>         /* paranoia check in case a signal arrived */
> @@ -2068,15 +2075,16 @@ static int dvb_frontend_do_ioctl(struct file *fil=
e, unsigned int cmd,
>         struct dvb_frontend_private *fepriv =3D fe->frontend_priv;
>         int err;
>
> -       dev_dbg(fe->dvb->device, "%s: (%d)\n", __func__, _IOC_NR(cmd));
>         if (down_interruptible(&fepriv->sem))
>                 return -ERESTARTSYS;
>
> -       if (fe->exit !=3D DVB_FE_NO_EXIT) {
> +       if (READ_ONCE(fe->exit) !=3D DVB_FE_NO_EXIT) {
>                 up(&fepriv->sem);
>                 return -ENODEV;
>         }
>
> +       dev_dbg(fe->dvb->device, "%s: (%d)\n", __func__, _IOC_NR(cmd));
> +
>         /*
>          * If the frontend is opened in read-only mode, only the ioctls
>          * that don't interfere with the tune logic should be accepted.
> @@ -2246,6 +2254,11 @@ static long dvb_frontend_compat_ioctl(struct file =
*file, unsigned int cmd,
>                 if (down_interruptible(&fepriv->sem))
>                         return -ERESTARTSYS;
>
> +               if (READ_ONCE(fe->exit) !=3D DVB_FE_NO_EXIT) {
> +                       up(&fepriv->sem);
> +                       return -ENODEV;
> +               }
> +
>                 err =3D dvb_frontend_handle_compat_ioctl(file, cmd, arg);
>
>                 up(&fepriv->sem);
> @@ -2751,10 +2764,11 @@ static __poll_t dvb_frontend_poll(struct file *fi=
le, struct poll_table_struct *w
>         struct dvb_frontend *fe =3D dvbdev->priv;
>         struct dvb_frontend_private *fepriv =3D fe->frontend_priv;
>
> -       dev_dbg_ratelimited(fe->dvb->device, "%s:\n", __func__);
> -
>         poll_wait(file, &fepriv->events.wait_queue, wait);
>
> +       if (READ_ONCE(fe->exit) =3D=3D DVB_FE_DEVICE_REMOVED)
> +               return EPOLLERR | EPOLLHUP;
> +
>         if (fepriv->events.eventw !=3D fepriv->events.eventr)
>                 return (EPOLLIN | EPOLLRDNORM | EPOLLPRI);
>
> @@ -2927,31 +2941,33 @@ static int dvb_frontend_release(struct inode *ino=
de, struct file *file)
>         struct dvb_frontend_private *fepriv =3D fe->frontend_priv;
>         int ret;
>
> -       dev_dbg(fe->dvb->device, "%s:\n", __func__);
> -
>         if ((file->f_flags & O_ACCMODE) !=3D O_RDONLY) {
>                 fepriv->release_jiffies =3D jiffies;
>                 mb();
>         }
>
> -       ret =3D dvb_generic_release(inode, file);
> +       scoped_guard(mutex, &fepriv->release_mutex) {
> +               ret =3D dvb_generic_release(inode, file);
>
> -       if (dvbdev->users =3D=3D -1) {
> -               wake_up(&fepriv->wait_queue);
> +               if (dvbdev->users =3D=3D -1) {
> +                       wake_up(&fepriv->wait_queue);
> +                       if (READ_ONCE(fe->exit) !=3D DVB_FE_DEVICE_REMOVE=
D) {
>  #ifdef CONFIG_MEDIA_CONTROLLER_DVB
> -               mutex_lock(&fe->dvb->mdev_lock);
> -               if (fe->dvb->mdev) {
> -                       mutex_lock(&fe->dvb->mdev->graph_mutex);
> -                       if (fe->dvb->mdev->disable_source)
> -                               fe->dvb->mdev->disable_source(dvbdev->ent=
ity);
> -                       mutex_unlock(&fe->dvb->mdev->graph_mutex);
> -               }
> -               mutex_unlock(&fe->dvb->mdev_lock);
> +                               mutex_lock(&fe->dvb->mdev_lock);
> +                               if (fe->dvb->mdev) {
> +                                       mutex_lock(&fe->dvb->mdev->graph_=
mutex);
> +                                       if (fe->dvb->mdev->disable_source=
)
> +                                               fe->dvb->mdev->disable_so=
urce(dvbdev->entity);
> +                                       mutex_unlock(&fe->dvb->mdev->grap=
h_mutex);
> +                               }
> +                               mutex_unlock(&fe->dvb->mdev_lock);
>  #endif
> -               if (fe->exit !=3D DVB_FE_NO_EXIT)
> -                       wake_up(&dvbdev->wait_queue);
> -               if (fe->ops.ts_bus_ctrl)
> -                       fe->ops.ts_bus_ctrl(fe, 0);
> +                               if (fe->ops.ts_bus_ctrl)
> +                                       fe->ops.ts_bus_ctrl(fe, 0);
> +                       }
> +                       if (READ_ONCE(fe->exit) !=3D DVB_FE_NO_EXIT)
> +                               wake_up(&dvbdev->wait_queue);
> +               }
>         }
>
>         dvb_frontend_put(fe);
> @@ -3061,6 +3077,7 @@ int dvb_register_frontend(struct dvb_adapter *dvb,
>         dvb_frontend_get(fe);
>
>         sema_init(&fepriv->sem, 1);
> +       mutex_init(&fepriv->release_mutex);
>         init_waitqueue_head(&fepriv->wait_queue);
>         init_waitqueue_head(&fepriv->events.wait_queue);
>         mutex_init(&fepriv->events.mtx);
> @@ -3095,13 +3112,67 @@ EXPORT_SYMBOL(dvb_register_frontend);
>  int dvb_unregister_frontend(struct dvb_frontend *fe)
>  {
>         struct dvb_frontend_private *fepriv =3D fe->frontend_priv;
> +       struct dvb_device *dvbdev =3D fepriv->dvbdev;
>
>         dev_dbg(fe->dvb->device, "%s:\n", __func__);
>
> -       mutex_lock(&frontend_mutex);
> -       dvb_frontend_stop(fe);
> -       dvb_remove_device(fepriv->dvbdev);
> +       /*
> +        * Phase 1: Unpublish and deactivate the minor so no dvb_frontend=
_open()
> +        * can be in flight or enter afterwards.
> +        */
> +       dvb_deactivate_device(dvbdev);
> +
> +       /*
> +        * Phase 2: Serialize with dvb_frontend_release(), mark the front=
end
> +        * permanently removed, wake event waiters, stop the tuning threa=
d, and
> +        * drain in-flight ioctls.
> +        */
> +       scoped_guard(mutex, &fepriv->release_mutex) {
> +               WRITE_ONCE(fe->exit, DVB_FE_DEVICE_REMOVED);
> +               /*
> +                * Ensure fe->exit is visible before waking event waiters=
 and
> +                * proceeding with teardown; pairs with the waitqueue ord=
ering
> +                * before READ_ONCE(fe->exit) in dvb_frontend_get_event()=
 and
> +                * dvb_frontend_poll().
> +                */
> +               mb();
> +               wake_up_interruptible(&fepriv->events.wait_queue);
> +
> +               dvb_frontend_stop(fe);
>
> +               /* Drain any in-flight ioctls before tearing down resourc=
es. */
> +               down(&fepriv->sem);
> +               up(&fepriv->sem);
> +
> +               /*
> +                * Phase 3: While dvbdev->entity and fe->dvb are still al=
ive,
> +                * tear down active media state if fds remain open, then =
detach
> +                * the un-refcounted adapter pointer.
> +                */
> +#ifdef CONFIG_MEDIA_CONTROLLER_DVB
> +               if (dvbdev->users !=3D -1) {
> +                       mutex_lock(&fe->dvb->mdev_lock);
> +                       if (fe->dvb->mdev) {
> +                               mutex_lock(&fe->dvb->mdev->graph_mutex);
> +                               if (fe->dvb->mdev->disable_source)
> +                                       fe->dvb->mdev->disable_source(dvb=
dev->entity);
> +                               mutex_unlock(&fe->dvb->mdev->graph_mutex)=
;
> +                       }
> +                       mutex_unlock(&fe->dvb->mdev_lock);
> +               }
> +#endif
> +               fe->dvb =3D NULL;
> +
> +               wake_up(&fepriv->wait_queue);
> +               wake_up(&dvbdev->wait_queue);
> +       }
> +
> +       /*
> +        * Phase 4: Remove media entities and device list entry, then dro=
p the
> +        * registration reference.
> +        */
> +       mutex_lock(&frontend_mutex);
> +       dvb_remove_device(dvbdev);
>         /* fe is invalid now */
>         mutex_unlock(&frontend_mutex);
>         dvb_frontend_put(fe);
> diff --git a/drivers/media/dvb-core/dvbdev.c b/drivers/media/dvb-core/dvb=
dev.c
> index d753d3295..f1ee2b4e0 100644
> --- a/drivers/media/dvb-core/dvbdev.c
> +++ b/drivers/media/dvb-core/dvbdev.c
> @@ -591,19 +591,28 @@ int dvb_register_device(struct dvb_adapter *adap, s=
truct dvb_device **pdvbdev,
>  }
>  EXPORT_SYMBOL(dvb_register_device);
>
> -void dvb_remove_device(struct dvb_device *dvbdev)
> +void dvb_deactivate_device(struct dvb_device *dvbdev)
>  {
>         if (!dvbdev)
>                 return;
>
>         down_write(&minor_rwsem);
> -       dvb_minors[dvbdev->minor] =3D NULL;
> -       dvb_device_put(dvbdev);
> +       if (dvb_minors[dvbdev->minor] =3D=3D dvbdev) {
> +               device_destroy(dvb_class, MKDEV(DVB_MAJOR, dvbdev->minor)=
);
> +               dvb_minors[dvbdev->minor] =3D NULL;
> +               dvb_device_put(dvbdev);
> +       }
>         up_write(&minor_rwsem);
> +}
>
> -       dvb_media_device_free(dvbdev);
> +void dvb_remove_device(struct dvb_device *dvbdev)
> +{
> +       if (!dvbdev)
> +               return;
>
> -       device_destroy(dvb_class, MKDEV(DVB_MAJOR, dvbdev->minor));
> +       dvb_deactivate_device(dvbdev);
> +
> +       dvb_media_device_free(dvbdev);
>
>         list_del(&dvbdev->list_head);
>  }
> diff --git a/include/media/dvbdev.h b/include/media/dvbdev.h
> index e5a00d126..37dc6cd63 100644
> --- a/include/media/dvbdev.h
> +++ b/include/media/dvbdev.h
> @@ -263,6 +263,18 @@ int dvb_register_device(struct dvb_adapter *adap,
>                         enum dvb_device_type type,
>                         int demux_sink_pads);
>
> +/**
> + * dvb_deactivate_device - Unpublish and deactivate a registered DVB dev=
ice
> + *
> + * @dvbdev:    pointer to struct dvb_device
> + *
> + * Destroys the device node, removes @dvbdev from the minor table under
> + * minor_rwsem to drain in-flight opens and block future opens, and drop=
s the
> + * minor table reference. Idempotent when called more than once for the =
same
> + * @dvbdev.
> + */
> +void dvb_deactivate_device(struct dvb_device *dvbdev);
> +
>  /**
>   * dvb_remove_device - Remove a registered DVB device
>   *
>
>
> base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
> --
> This is an AI-generated patch subject to moderation.
> Reply with '#syz upstream' to Sign-off the patch as a human author
> and send it to the upstream kernel mailing lists.
> Reply with '#syz reject' to reject it ('#syz unreject' to undo).
> Reply with '#syz hold' to stop reporting the bug further ('#syz unhold' t=
o undo).
>
> See https://goo.gle/syzbot-ai-patches for information about AI-generated =
patches.
> You can comment on the patch as usual, syzbot will try to address
> the comments and send a new version of the patch if necessary.
> syzbot engineers can be reached at syzkaller@googlegroups.com.
>
> --
> You received this message because you are subscribed to the Google Groups=
 "syzkaller-upstream-moderation" group.
> To unsubscribe from this group and stop receiving emails from it, send an=
 email to syzkaller-upstream-moderation+unsubscribe@googlegroups.com.
> To view this discussion visit https://groups.google.com/d/msgid/syzkaller=
-upstream-moderation/8268fdf3-a9b6-4b21-8954-b2e76556d2ab%40mail.kernel.org=
.
